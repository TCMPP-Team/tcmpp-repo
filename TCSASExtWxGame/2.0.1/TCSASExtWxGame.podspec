Pod::Spec.new do |s|
  s.name         = "TCSASExtWxGame"
  s.version      = "2.0.1"
  s.summary      = "TCSAS WeChat MiniGame extension module."
  s.description  = <<-DESC
                    TCSAS WeChat MiniGame extension module for iOS.
                    Provides WeChat MiniGame runtime bridge for TCMPPSDK.
                   DESC
  s.license      = { :type => 'Proprietary',
                   :text => <<-LICENSE
                     copyright 2026 tencent Ltd. All rights reserved.
                     LICENSE
                    }
  s.authors      = { "stonelshi" => "stonelshi@tencent.com" }
  s.homepage     = "https://git.code.oa.com/groot-components/TCSASExtWxGame"
  s.source       = { :http => 'https://tmf-warehouse-1314481471.cos.ap-beijing.myqcloud.com/tcmpp/ios-sdk/TCSASExtWxGame/2.0.1/TCSASExtWxGame_2.0.1.zip' }
  s.ios.deployment_target = "14.0"
  s.requires_arc = true
  s.static_framework = true

  s.pod_target_xcconfig = {
    'CLANG_ENABLE_MODULES' => 'YES',
    'DEFINES_MODULE' => 'YES',
    'IPHONEOS_DEPLOYMENT_TARGET' => '14.0'
  }
  s.user_target_xcconfig = {
    'OTHER_LDFLAGS' => '$(inherited) -ObjC'
  }

  s.default_subspecs = 'Core'

  s.subspec 'Core' do |ss|
    ss.dependency 'TCMPPSDK', '>= 2.4.8'
    ss.frameworks = 'WebKit', 'SystemConfiguration', 'CoreTelephony', 'Security'
    ss.libraries  = 'z', 'sqlite3.0', 'c++'
    ss.vendored_frameworks = [
      'TCSASExtWxGame.xcframework',
      'WGameSdkWrapper.xcframework',
      'WeAppCoreSDK.xcframework'
    ]
  end

  s.subspec 'Admob' do |ss|
    ss.dependency 'TCSASExtWxGame/Core'
    ss.dependency 'Google-Mobile-Ads-SDK', '>= 9.0'
    ss.vendored_frameworks = 'WGameSdkWrapperAdmob.xcframework'
  end
end
