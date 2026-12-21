import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_spacing.dart';
import '../ad_config.dart';
import '../ads_controller.dart';
import '../ads_scope.dart';

/// Banner ad slot shown only after UMP consent allows ad requests.
///
/// The banner is an anchored adaptive banner sized to the available width.
/// While consent is pending, denied, or the ad fails to load, the widget
/// collapses to nothing so the surrounding layout stays unchanged.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _banner;
  bool _loading = false;
  bool _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final AdsController? ads = AdsScope.maybeOf(context);
    if (ads == null || !ads.canRequestAds || !AdConfig.isSupported) {
      return;
    }
    if (_banner == null && !_loading && !_failed) {
      _loading = true;
      _load();
    }
  }

  Future<void> _load() async {
    BannerAd? banner;
    try {
      final int width = MediaQuery.sizeOf(context).width.truncate();
      final AnchoredAdaptiveBannerAdSize? adaptive = width > 0
          ? await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width)
          : null;
      if (!mounted) {
        return;
      }
      final AdSize size = adaptive ?? AdSize.banner;
      banner = BannerAd(
        size: size,
        adUnitId: AdConfig.bannerAdUnitId,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (Ad ad) {
            if (!mounted) {
              ad.dispose();
              return;
            }
            setState(() {
              _banner = ad as BannerAd;
              _loading = false;
            });
          },
          onAdFailedToLoad: (Ad ad, LoadAdError error) {
            ad.dispose();
            if (!mounted) {
              return;
            }
            setState(() {
              _loading = false;
              _failed = true;
            });
          },
        ),
      );
      await banner.load();
    } catch (error) {
      banner?.dispose();
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  @override
  void dispose() {
    _banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final BannerAd? banner = _banner;
    if (banner == null) {
      return const SizedBox.shrink();
    }
    final ThemeData theme = Theme.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double width = banner.size.width.toDouble();
    final double height = banner.size.height.toDouble();

    return Semantics(
      container: true,
      label: l10n.advertisement,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              l10n.advertisement,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 2),
            Center(
              child: SizedBox(
                key: const Key('ad-banner'),
                width: width,
                height: height,
                child: AdWidget(ad: banner),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
