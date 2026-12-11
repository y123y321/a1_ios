
#import "QYCLA_ShareManager.h"
#import "QYCLA_ShareBaseModel.h"



@implementation QYCLA_ShareManager

+ (void)qyFunc_shareToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel qyParm_platform:(SSDKPlatformType)qyParm_platform {
    [self qyFunc_shareToThirdWithModel:qyParm_baseModel qyParm_platform:qyParm_platform qySucHandler:^(SSDKPlatformType qyParm_platform) {
        
    }];
}

+ (void)qyFunc_shareToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel qyParm_platform:(SSDKPlatformType)qyParm_platform qySucHandler:(nonnull void (^)(SSDKPlatformType))qySucHandler
{
    
 
    
    NSMutableDictionary *params = [NSMutableDictionary dictionary];
    
    
    if (qyParm_platform == SSDKPlatformTypeSinaWeibo) {
        [params SSDKSetupSinaWeiboShareParamsByText:[NSString stringWithFormat:@"%@%@", qyParm_baseModel.content, qyParm_baseModel.url]
                                                title:qyParm_baseModel.title
                                                images:qyParm_baseModel.image
                                                   video:nil
                                                     url:nil
                                                latitude:0
                                               longitude:0
                                                objectID:0
                                         isShareToStory:false
                                                    type:SSDKContentTypeImage];
        
    } else {
        
        [params SSDKSetupShareParamsByText:qyParm_baseModel.content images:qyParm_baseModel.image url:[NSURL URLWithString:qyParm_baseModel.url] title:qyParm_baseModel.title type:SSDKContentTypeAuto];
    }
    
    
    
    [ShareSDK share:qyParm_platform parameters:params onStateChanged:^(SSDKResponseState state, NSDictionary *userData, SSDKContentEntity *contentEntity, NSError *error) {
        
        switch (state) {
            case SSDKResponseStateUpload:
                break;
            case SSDKResponseStateSuccess:
                
                if (qySucHandler) {
                    qySucHandler(qyParm_platform);
                }
                
                break;
            case SSDKResponseStateFail:
            {
                kLog(@"--%@",error.description);
                break;
            }
            case SSDKResponseStateCancel:
                break;
                
            default:
                break;
        }
    }];
    
}

+ (void)qyFunc_shareWeChatToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel {
    
    NSMutableDictionary *params = [NSMutableDictionary dictionary];

    [params SSDKSetupShareParamsByText:@"--" images:qyParm_baseModel.image url:nil title:qyParm_baseModel.title type:SSDKContentTypeImage];




    
    [ShareSDK share:SSDKPlatformTypeWechat parameters:params onStateChanged:^(SSDKResponseState state, NSDictionary *userData, SSDKContentEntity *contentEntity, NSError *error) {
        
        switch (state) {
            case SSDKResponseStateUpload:
                break;
            case SSDKResponseStateSuccess:
                break;
            case SSDKResponseStateFail:
            {
                kLog(@"--%@",error.description);
                break;
            }
            case SSDKResponseStateCancel:
                break;
                
            default:
                break;
        }
    }];
    
}

@end
