
#import "QYCLA_UploadGroupImageTool.h"

#import "QYCLA_Loading.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_CZHUploadFileTool.h"

@interface QYCLA_UploadGroupImageTool ()

@end

@implementation QYCLA_UploadGroupImageTool


+ (void)qyFunc_uploadImageWithAssets:(NSArray <PHAsset *> *)assets protos:(NSArray <UIImage *>*)qyParm_photos qySucHandler:(void (^)(NSString *urls))qySucHandler {
    
    
    NSMutableArray <NSString *>* qyParm_photoArray = [NSMutableArray array];
    
    NSInteger assetCount = assets.count;
    
    dispatch_group_t group = dispatch_group_create();
    
    [[QYCLA_Loading shareInstance] qyFunc_showLoading];
    
    for (NSInteger i = 0; i < assetCount; i++) {
        
        
        dispatch_group_enter(group);
        
        dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
            
            UIImage *qyParm_selectImage = qyParm_photos[i];
            
            PHAsset *selectAsset = assets[i];
            
            NSString *fileName = [selectAsset valueForKey:kHMD("filename")];


            
            [self qyParm_writeImageToLocalWithImage:qyParm_selectImage fileName:fileName group:group qyParm_photoArray:qyParm_photoArray];

        });
    }
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        
        [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        
        NSString *urls = [qyParm_photoArray componentsJoinedByString:@","];




        
        if (qySucHandler) {
            qySucHandler(urls);
        }
        
    });
    
    
}



+ (void)qyParm_writeImageToLocalWithImage:(UIImage *)image fileName:(NSString *)fileName group:(dispatch_group_t)group qyParm_photoArray:(NSMutableArray *)qyParm_photoArray{
    kWeakObj(self);
    [QYCLA_CZHFileTool qyFunc_writeImageToFileWithImage:image imageFileName:fileName successBlock:^(NSString * _Nonnull newFilePath) {
        kStrongObj(self);
        [self qyParm_uploadFileWithFilePath:newFilePath type:CZHUploadFilePhoto group:group qyParm_photoArray:qyParm_photoArray];
    } qyFiaHandler:^{
        dispatch_group_leave(group);
    }];
}

+ (void)qyParm_uploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type group:(dispatch_group_t)group qyParm_photoArray:(NSMutableArray *)qyParm_photoArray {
    
    kWeakObj(self);
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        kLog(@"----imagepicker上传成功--%@", qyParm_urlString);
        dispatch_group_leave(group);
        kStrongObj(self);
        [qyParm_photoArray addObject:qyParm_urlString];
        
        
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        kLog(@"----imagepicker上传失败--%@", error);
        
        dispatch_group_leave(group);
        
    } progressHandler:^(CGFloat progress) {
        kLog(@"----imagepicker上传进度--%f", progress);
        
    } showLoading:NO];
    
}



@end
