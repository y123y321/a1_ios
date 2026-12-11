# 下面两行是指明依赖库的来源地址
#source 'https://github.com/CocoaPods/Specs.git'
#source 'https://github.com/Artsy/Specs.git'
source 'https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git'

# 不进行代码签名
post_install do |installer|
  installer.pods_project.targets.each do |target|
    if target.respond_to?(:product_type) and target.product_type == 'com.apple.product-type.bundle'
      target.build_configurations.each do |config|
        config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
        config.build_settings['CODE_SIGN_IDENTITY'] = ''
      end
    end
  end
end

platform :ios, '11.0'
target 'QYPUCT' do
  
pod 'SnapKit','5.6.0', :modular_headers => true

#pod 'WHC_Model'
pod 'YYModel'
pod 'YYCache'
pod 'YYImage'
pod 'YYWebImage'
pod 'YYText'
pod 'YYCategories'

#pod 'YYKeyboardManager'
#pod 'YYDispatchQueuePool'
#pod 'YYAsyncLayer'

pod 'MJRefresh'
pod 'IQKeyboardManager' 
pod 'GTMBase64'
#pod 'SDCycleScrollView'
pod 'SSZipArchive'
#pod 'JXCategoryView', '~> 1.5.0'
pod 'JXCategoryView'
pod 'JXPagingView/Pager', ' 1.1.18'

#pod 'JPush'
pod 'TZImagePickerController'
pod 'SDWebImage'
pod 'lottie-ios',' ~>2.5.3'

pod 'CYLTabBarController', '~> 1.29.1'
#pod 'CYLTabBarController/Lottie'
pod 'AFNetworking', '~> 4.0'

pod 'SVGAPlayer',' 2.3.5'
#pod 'HWPanModal'
pod 'Bugly'
#pod 'TXLiteAVSDK_TRTC'
#pod 'Protobuf'
#pod 'ZFPlayer/ijkplayer'
pod 'CocoaHTTPServer'

#pod "WMZTags"
pod 'mob_sharesdk'
pod 'mob_sharesdk/ShareSDKPlatforms/QQ'
#pod 'mob_sharesdk/ShareSDKPlatforms/WeChat'
pod 'mob_sharesdk/ShareSDKPlatforms/Apple'
pod 'mob_sharesdk/ShareSDKExtension'

pod 'UMCommon'
pod 'UMDevice'
pod 'UMAPM'
#pod 'MBProgressHUD'
#pod 'MLeaksFinder'

pod 'GZIP', '~> 1.3.0'
#pod 'WBCloudReflectionFaceVerify_framework', :path => './WBCloudReflectionFaceVerify_framework'

#(5.1.62)
pod 'TXIMSDK_iOS'

pod 'ReactiveObjC'

pod 'SocketRocket'

pod 'AlipaySDK-iOS'
pod 'mob_sharesdk/ShareSDKPlatforms/WeChatFull'

#选择框
pod 'BRPickerView'

pod 'QGVAPlayer'
#3.21.0
pod 'ZegoExpressAudio'

pod 'GKNavigationBar'

pod 'QCloudCOSXML'

pod 'ASValueTrackingSlider'
pod 'LEEAlert'
pod 'NTESQuickPass'
pod 'WHC_ModelSqliteKit/SQLCipher'
pod 'pop'
pod 'JJException'
pod 'LookinServer', :configurations => ['Debug']
pod 'FLEX' ,  :configurations  =>  [ 'Debug' ]

end

