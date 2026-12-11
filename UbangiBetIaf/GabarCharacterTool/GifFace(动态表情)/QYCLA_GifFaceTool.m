

#import "QYCLA_GifFaceTool.h"
#import "QYCLA_GifFaceModel.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_DownloadTool.h"
@interface YZEDownloadGifFaceModel : NSObject

@property (nonatomic, copy) NSString *downloadUrl;
@property (nonatomic, copy) NSString *downloadPath;
@end

@implementation YZEDownloadGifFaceModel


@end

@implementation QYCLA_GifFaceTool

+ (instancetype)shareInstance {
    static QYCLA_GifFaceTool *_qyParm_tool = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        
        _qyParm_tool = [[QYCLA_GifFaceTool alloc] init];
        
    });
    return _qyParm_tool;
}

- (SDAnimatedImage *)qyFunc_getGifFaceImageWithEmoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift {
    
    NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGifFace];
    
    NSString *extention = [emoticon_gift pathExtension];
    
    NSString *pathComnnent = [NSString stringWithFormat:@"%@%@.%@", emoticon_name, emoticon_id, extention];
    
    NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:pathComnnent];
    
    NSData *data = [NSData dataWithContentsOfFile:imageFilePath];

    SDAnimatedImage *image = [SDAnimatedImage imageWithData:data scale:2];
    [image preloadAllFrames];
    return image;

}


- (void)qyFunc_downloadGifFace {
    
    [self qyFunc_downloadGifFaceWithGifFaceData:^(id  _Nonnull responseObject) {
        
    }];
    
}

- (void)qyFunc_downloadGifFaceWithGifFaceData:(void (^)(id responseObject))gifFaceData {
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/seatEmoticon") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        if (gifFaceData) {
            gifFaceData(responseObject);
        }
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:@"list"];



        
        NSString *faceDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGifFace];
        NSMutableArray *neddDownloadGifFaceArray = [NSMutableArray array];
     
        for (NSDictionary *dic in list) {
            
             QYCLA_GifFaceModel *faceModel = [QYCLA_GifFaceModel qyFunc_modelWithJson:dic];
            
            NSString *iconExtention = [faceModel.seat_emoticon_icon pathExtension];
            
            
            YZEDownloadGifFaceModel *icon = [[YZEDownloadGifFaceModel alloc] init];
            icon.downloadUrl = faceModel.seat_emoticon_icon;
            icon.downloadPath = [faceDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", faceModel.seat_emoticon_name,faceModel.seat_emoticon_id, iconExtention]];
            
            [neddDownloadGifFaceArray addObject:icon];
            
            
           
            
            NSString *gifExtention = [faceModel.seat_emoticon_gif pathExtension];

            YZEDownloadGifFaceModel *gif = [[YZEDownloadGifFaceModel alloc] init];
            gif.downloadUrl = faceModel.seat_emoticon_gif;
            gif.downloadPath = [faceDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", faceModel.seat_emoticon_name,faceModel.seat_emoticon_id, gifExtention]];
            
            
            [neddDownloadGifFaceArray addObject:gif];
  
            
        }
        
        [self qyFunc_checkGifFaceNeedDownloadWithArray:neddDownloadGifFaceArray faceDirectory:faceDirectory];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_checkGifFaceNeedDownloadWithArray:(NSMutableArray *)needDownloadIconArray faceDirectory:(NSString *)faceDirectory {

    NSArray *qyParm_faceArray = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:faceDirectory error:nil];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:needDownloadIconArray];
    
    for (YZEDownloadGifFaceModel *download in templeArray) {

        for (NSString *existPath in qyParm_faceArray) {
            
            if ([existPath isEqualToString:download.downloadPath.lastPathComponent]) {
                [needDownloadIconArray removeObject:download];
            }
        }
    }
    
    
    for (YZEDownloadGifFaceModel *download in needDownloadIconArray) {
        
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:download.downloadUrl downloadPath:download.downloadPath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {

            kLog(@"下载完成---%@---",download.downloadPath);
        }];
    }
    
}



@end
