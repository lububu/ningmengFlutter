import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'custom_assets_viewer_delegate.dart';

/// 自定义相册资源路由
class CustomAssetsDelegate extends DefaultAssetPickerBuilderDelegate {
  CustomAssetsDelegate({
    required super.provider,
    required super.initialPermission,
    super.gridCount,
    super.pickerTheme,
    super.specialItemPosition,
    super.specialItemBuilder,
    super.loadingIndicatorBuilder,
    super.selectPredicate,
    super.shouldRevertGrid,
    super.limitedPermissionOverlayPredicate,
    super.pathNameBuilder,
    super.assetsChangeCallback,
    super.assetsChangeRefreshPredicate,
    super.themeColor,
    super.textDelegate,
    super.locale,
    super.gridThumbnailSize = defaultAssetGridPreviewSize,
    super.previewThumbnailSize,
    super.specialPickerType,
    super.keepScrollOffset = false,
    super.shouldAutoplayPreview = false,
  });

  @override
  Future<void> viewAsset(
    BuildContext context,
    int? index,
    AssetEntity currentAsset,
  ) async {
    final p = context.read<DefaultAssetPickerProvider>();
    // - When we reached the maximum select count and the asset is not selected,
    //   do nothing.
    // - When the special type is WeChat Moment, pictures and videos cannot
    //   be selected at the same time. Video select should be banned if any
    //   pictures are selected.
    if ((!p.selectedAssets.contains(currentAsset) && p.selectedMaximumAssets) ||
        (isWeChatMoment &&
            currentAsset.type == AssetType.video &&
            p.selectedAssets.isNotEmpty)) {
      return;
    }
    final revert = effectiveShouldRevertGrid(context);
    // ignore: no_leading_underscores_for_local_identifiers
    final int _debugFlow; // Only for debug process.
    final List<AssetEntity> current;
    final List<AssetEntity>? selected;
    final int effectiveIndex;
    if (isWeChatMoment) {
      if (currentAsset.type == AssetType.video) {
        current = <AssetEntity>[currentAsset];
        selected = null;
        effectiveIndex = 0;
        _debugFlow = 10;
      } else {
        final List<AssetEntity> list;
        if (index == null) {
          list = p.selectedAssets.reversed.toList(growable: false);
        } else {
          list = p.currentAssets;
        }
        current = list.where((e) => e.type == AssetType.image).toList();
        selected = p.selectedAssets;
        final i = current.indexOf(currentAsset);
        effectiveIndex = revert ? current.length - i - 1 : i;
        _debugFlow = switch ((index == null, revert)) {
          (true, true) => 21,
          (true, false) => 20,
          (false, true) => 31,
          (false, false) => 30,
        };
      }
    } else {
      selected = p.selectedAssets;
      final List<AssetEntity> list;
      if (index == null) {
        if (revert) {
          list = p.selectedAssets.reversed.toList(growable: false);
        } else {
          list = p.selectedAssets;
        }
        effectiveIndex = selected.indexOf(currentAsset);
        current = list;
      } else {
        current = p.currentAssets;
        effectiveIndex = revert ? current.length - index - 1 : index;
      }
      _debugFlow = switch ((index == null, revert)) {
        (true, true) => 41,
        (true, false) => 40,
        (false, true) => 51,
        (false, false) => 50,
      };
    }
    if (current.isEmpty) {
      throw StateError('Previewing empty assets is not allowed. $_debugFlow');
    }
    final List<AssetEntity>? result =
        await AssetPickerViewer.pushToViewerWithDelegate(
      context,
      delegate: CustomAssetsViewerDelegate(
        currentIndex: effectiveIndex,
        previewAssets: current,
        themeData: theme,
        previewThumbnailSize: previewThumbnailSize,
        selectPredicate: selectPredicate,
        selectedAssets: selected,
        provider: selected != null
            ? AssetPickerViewerProvider<AssetEntity>(
                selected,
                maxAssets: p.maxAssets,
              )
            : null,
        selectorProvider: p,
        specialPickerType: specialPickerType,
        maxAssets: p.maxAssets,
        shouldReversePreview: revert,
        shouldAutoplayPreview: shouldAutoplayPreview,
      ),
    );
    if (!context.mounted) {
      return;
    }
    if (result != null) {
      Navigator.maybeOf(context)?.maybePop(result);
    }
  }
}

/// 获取自定义相册资源路由
Future<AssetPickerBuilderDelegate<AssetEntity, AssetPathEntity>?>
    findAssetDelegate(
  BuildContext context,
  AssetPickerConfig pickerConfig,
  int count,
) async {
  final AssetPickerPageRoute<List<AssetEntity>> route =
      AssetPickerPageRoute<List<AssetEntity>>(
          builder: (_) => const SizedBox.shrink());
  final DefaultAssetPickerProvider provider = DefaultAssetPickerProvider(
    maxAssets: pickerConfig.maxAssets,
    pageSize: pickerConfig.pageSize,
    pathThumbnailSize: pickerConfig.pathThumbnailSize,
    selectedAssets: pickerConfig.selectedAssets,
    requestType: pickerConfig.requestType,
    sortPathDelegate: pickerConfig.sortPathDelegate,
    filterOptions: pickerConfig.filterOptions,
    initializeDelayDuration: route.transitionDuration,
  );
  const PermissionState ps = PermissionState.authorized;
  if (!context.mounted) {
    return null;
  }
  return CustomAssetsDelegate(
    provider: provider,
    initialPermission: ps,
    gridCount: pickerConfig.gridCount,
    pickerTheme: pickerConfig.pickerTheme,
    gridThumbnailSize: pickerConfig.gridThumbnailSize,
    previewThumbnailSize: pickerConfig.previewThumbnailSize,
    specialPickerType: pickerConfig.specialPickerType,
    specialItemPosition: pickerConfig.specialItemPosition,
    specialItemBuilder: pickerConfig.specialItemBuilder,
    loadingIndicatorBuilder: pickerConfig.loadingIndicatorBuilder,
    selectPredicate: pickerConfig.selectPredicate,
    shouldRevertGrid: pickerConfig.shouldRevertGrid,
    limitedPermissionOverlayPredicate:
        pickerConfig.limitedPermissionOverlayPredicate,
    pathNameBuilder: pickerConfig.pathNameBuilder,
    assetsChangeCallback: pickerConfig.assetsChangeCallback,
    assetsChangeRefreshPredicate: pickerConfig.assetsChangeRefreshPredicate,
    textDelegate: pickerConfig.textDelegate,
    themeColor: pickerConfig.themeColor,
    locale: Localizations.maybeLocaleOf(context),
    shouldAutoplayPreview: pickerConfig.shouldAutoplayPreview,
  );
}
