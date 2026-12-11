
#import "QYCLA_YZEUploadProcessTool.h"
#import <MobileCoreServices/MobileCoreServices.h>
#import "QYCLA_CZHFileTool.h"

@implementation QYCLA_YZEUploadProcessTool


+ (void)qyParm_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage processAndUploadSuccessHandler:(void (^)(NSString *photoUrl))processAndUploadSuccessHandler {
    
    NSArray *resourceList = [PHAssetResource assetResourcesForAsset:asset];
    [resourceList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        PHAssetResource *resource = obj;
        PHAssetResourceRequestOptions *option = [[PHAssetResourceRequestOptions alloc]init];
        option.networkAccessAllowed = YES;
        
        NSString *fileName = [QYCLA_CZHFileTool qyFunc_appendTimeStampWithFileName:resource.originalFilename];
        
        if ([resource.uniformTypeIdentifier isEqualToString:kHMD("com.compuserve.gif")]) {

            
            NSString *imageFilePath = [QYCLA_CZHFileTool qyFunc_getGIFPhotoFilePathWithFileName:fileName];
            
            __block NSData *data = [[NSData alloc]init];
            [[PHAssetResourceManager defaultManager] writeDataForAssetResource:resource toFile:[NSURL fileURLWithPath:imageFilePath]  options:option completionHandler:^(NSError * _Nullable error) {
                
                data = [NSData dataWithContentsOfURL:[NSURL fileURLWithPath:imageFilePath]];
                
                [self qyParm_uploadFileWithFilePath:imageFilePath type:CZHUploadFilePhoto qySucHandler:^(NSString *qyParm_urlString) {
                    
                    if(processAndUploadSuccessHandler) {
                        processAndUploadSuccessHandler(qyParm_urlString);
                    }
                } qyFiaHandler:^{
                    
                }];
            }];
            
        } else {////不是gif



            
            [self qyParm_writeImageToLocalAndUploadWithImage:animatedImage fileName:fileName qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
                
                if(processAndUploadSuccessHandler) {
                    processAndUploadSuccessHandler(qyParm_urlString);
                }
            } qyFiaHandler:^{
                
            }];
            
        }
    }];

}


+ (void)qyParm_isGifWithPhAsset:(PHAsset *)asset animatedImage:(UIImage *)animatedImage processSuccessHandler:(void (^)(NSString *photoPath))processSuccessHandler {
    
        NSArray *resourceList = [PHAssetResource assetResourcesForAsset:asset];
        [resourceList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            PHAssetResource *resource = obj;
            PHAssetResourceRequestOptions *option = [[PHAssetResourceRequestOptions alloc]init];
            option.networkAccessAllowed = YES;
            
            NSString *fileName = [QYCLA_CZHFileTool qyFunc_appendTimeStampWithFileName:resource.originalFilename];
            
            if ([resource.uniformTypeIdentifier isEqualToString:kHMD("com.compuserve.gif")]) {


                NSString *imageFilePath = [QYCLA_CZHFileTool qyFunc_getGIFPhotoFilePathWithFileName:fileName];

                __block NSData *data = [[NSData alloc]init];
                [[PHAssetResourceManager defaultManager] writeDataForAssetResource:resource toFile:[NSURL fileURLWithPath:imageFilePath]  options:option completionHandler:^(NSError * _Nullable error) {
               
                    data = [NSData dataWithContentsOfURL:[NSURL fileURLWithPath:imageFilePath]];
                    
                    if(processSuccessHandler) {
                        processSuccessHandler(imageFilePath);
                    }
                }];
                
            } else {////不是gif



                
                [self qyParm_writeImageToLocalWithImage:animatedImage fileName:fileName qySucHandler:^(NSString *qyParm_urlString) {

                    if(processSuccessHandler) {
                        processSuccessHandler(qyParm_urlString);
                    }
                    
                } qyFiaHandler:^{

                }];
                
            }
        }];

}

+ (void)qyParm_writeImageToLocalAndUploadWithImage:(UIImage *)image fileName:(NSString *)fileName qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler {
    
    [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:image imageFileName:fileName successBlock:^(NSString * _Nonnull newFilePath) {
        
        [self qyParm_uploadFileWithFilePath:newFilePath type:CZHUploadFilePhoto qySucHandler:^(NSString *qyParm_urlString) {
            
            if (qySucHandler) {
                qySucHandler(qyParm_urlString);
            }
            
        } qyFiaHandler:^{
            if (qyFiaHandler) {
                qyFiaHandler();
            }
        }];
    } qyFiaHandler:^{
        if (qyFiaHandler) {
            qyFiaHandler();
        }
    }];
}

+ (void)qyParm_writeImageToLocalWithImage:(UIImage *)image fileName:(NSString *)fileName qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler {
    
    [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:image imageFileName:fileName successBlock:^(NSString * _Nonnull newFilePath) {
        
        if (qySucHandler) {
            qySucHandler(newFilePath);
        }
    } qyFiaHandler:^{
        if (qyFiaHandler) {
            qyFiaHandler();
        }
    }];
}


+ (void)qyParm_uploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(void))qyFiaHandler{
    
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        
        if (qySucHandler) {
            qySucHandler(qyParm_urlString);
        }
        
        
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        
        if (qyFiaHandler) {
            qyFiaHandler();
        }
        
    } progressHandler:^(CGFloat progress) {
        
    } showLoading:NO];
    
}



@end
