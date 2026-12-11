
#import "QYCLA_DownloadGiftTool.h"
#import "QYCLA_BaseGiftModel.h"
#import <AFNetworking.h>
#import "QYCLA_CZHFileTool.h"
#import <SSZipArchive.h>
#import "QYCLA_DownloadTool.h"

static NSString * const qyParm_HAVE_DOWNLOADED_DATA = @"HAVE_DOWNLOADED_DATA";


@interface YZEDownloadGiftIconModel : NSObject
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *downloadUrl;
@property (nonatomic, copy) NSString *filePath;


@end


@implementation YZEDownloadGiftIconModel

YYCodingImplementation

@end


@interface YZEDownloadGiftModel : NSObject
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *downloadUrl;
@property (nonatomic, copy) NSString *filePath;
@property (nonatomic, copy) NSString *zipPath;

@end


@implementation YZEDownloadGiftModel

YYCodingImplementation

@end

@interface QYCLA_DownloadGiftTool ()<SSZipArchiveDelegate>
@end

@implementation QYCLA_DownloadGiftTool

+ (instancetype)shareInstance {
    static QYCLA_DownloadGiftTool *_qyParm_tool = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        
        _qyParm_tool = [[QYCLA_DownloadGiftTool alloc] init];
        
    });
    return _qyParm_tool;
}

- (void)qyFunc_downloadGift {
    
    [self qyFunc_downloadGiftWithGiftData:^(id  _Nonnull responseObject) {
        
    } qyParm_isAll:YES qyParm_isRoom:false isMuicRoom:false];
    
}

- (void)qyFunc_downloadGiftWithGiftData:(void (^)(id responseObject))giftData {
    [self qyFunc_downloadGiftWithGiftData:giftData qyParm_isAll:NO qyParm_isRoom:false isMuicRoom:false];
}

- (void)qyFunc_downloadGiftWithGiftData:(void (^)(id _Nonnull))giftData qyParm_isRoom:(BOOL)qyParm_isRoom isMuicRoom:(BOOL)isMuicRoom{
    [self qyFunc_downloadGiftWithGiftData:giftData qyParm_isAll:NO qyParm_isRoom:qyParm_isRoom isMuicRoom:isMuicRoom];
}



- (void)qyFunc_downloadGiftWithGiftData:(void (^)(id responseObject))giftData qyParm_isAll:(BOOL)qyParm_isAll qyParm_isRoom:(BOOL)qyParm_isRoom isMuicRoom:(BOOL)isMuicRoom{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    if (qyParm_isAll == YES) {
        parameters[kHMD("is_all")] = @"Y";

    } else {
        parameters[kHMD("is_all")] = @"N";

    }
    if (qyParm_isRoom) {
        parameters[kHMD("position")] = kHMD("room");

    }else{
        parameters[@"red_envelope_chat"] = @"Y";
    }
    
    if (isMuicRoom) {
        parameters[kHMD("position")] = kHMD("music_game");

    }
    parameters[kHMD("show_fans_group_gift")] = @"Y";

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/gift/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        if (giftData) {
            giftData(responseObject);
        }
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *gift = [data valueForKey:kHMD("gift")];

        
        NSString *giftDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
        
        NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
        
        NSMutableArray *needDownloadGiftArray = [NSMutableArray array];
        NSMutableArray *neddDownloadIconArray = [NSMutableArray array];
        
        for (NSDictionary *dic in gift) {
            
            QYCLA_BaseGiftModel *qyParm_giftModel = [QYCLA_BaseGiftModel qyFunc_modelWithJson:dic];
            
            for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in qyParm_giftModel.items) {
                
                NSString *extention = [qyParm_detailModel.gift_logo pathExtension];
                
                YZEDownloadGiftIconModel*iconModel = [[YZEDownloadGiftIconModel alloc] init];
                iconModel.downloadUrl = qyParm_detailModel.gift_logo;
                iconModel.gift_id = qyParm_detailModel.gift_id;
                iconModel.gift_name = qyParm_detailModel.gift_name;
                iconModel.filePath = [giftIconDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", qyParm_detailModel.gift_name,qyParm_detailModel.gift_id, extention]];
                [neddDownloadIconArray addObject:iconModel];
                
                
                if (qyParm_detailModel.gift_source.isNotBlank) {
                    
                    NSString *sourceExtension = [[qyParm_detailModel.gift_source pathExtension] lowercaseString];
                    
                    YZEDownloadGiftModel *downloadModel = [[YZEDownloadGiftModel alloc] init];
                    downloadModel.downloadUrl = qyParm_detailModel.gift_source;
                    downloadModel.gift_id = qyParm_detailModel.gift_id;
                    downloadModel.gift_name = qyParm_detailModel.gift_name;
                    downloadModel.filePath = [giftDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@",qyParm_detailModel.gift_id]];
                    downloadModel.zipPath = [giftDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.%@",qyParm_detailModel.gift_id, sourceExtension]];
                    [needDownloadGiftArray addObject:downloadModel];
                    
                }
            }
        }
        
        [self qyFunc_checkGiftNeedDownloadOrUnarchiveWithArray:needDownloadGiftArray qyParm_directory:giftDirectory];
        
        [self qyFunc_checkGiftIconNeedDownloadWithArray:neddDownloadIconArray qyParm_directory:giftIconDirectory];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_downloadGiftWithGiftDataGetDraw:(void (^)(id _Nonnull))giftData{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/gift/DrawFlgYList") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (giftData) {
            giftData(responseObject);
        }
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *gift = [data valueForKey:@"list"];



        NSString *giftDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
        NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
        
        NSMutableArray *needDownloadGiftArray = [NSMutableArray array];
        NSMutableArray *neddDownloadIconArray = [NSMutableArray array];
        
        for (NSDictionary *dic in gift) {
            QYCLA_BaseGiftDetailModel *qyParm_detailModel = [QYCLA_BaseGiftDetailModel qyFunc_modelWithJson:dic];
            NSString *extention = [qyParm_detailModel.gift_logo pathExtension];
            
            YZEDownloadGiftIconModel*iconModel = [[YZEDownloadGiftIconModel alloc] init];
            iconModel.downloadUrl = qyParm_detailModel.gift_logo;
            iconModel.gift_id = qyParm_detailModel.gift_id;
            iconModel.gift_name = qyParm_detailModel.gift_name;
            iconModel.filePath = [giftIconDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", qyParm_detailModel.gift_name,qyParm_detailModel.gift_id, extention]];
            [neddDownloadIconArray addObject:iconModel];
            
            
            if (qyParm_detailModel.gift_source.isNotBlank) {
                
                NSString *sourceExtension = [[qyParm_detailModel.gift_source pathExtension] lowercaseString];
                
                YZEDownloadGiftModel *downloadModel = [[YZEDownloadGiftModel alloc] init];
                downloadModel.downloadUrl = qyParm_detailModel.gift_source;
                downloadModel.gift_id = qyParm_detailModel.gift_id;
                downloadModel.gift_name = qyParm_detailModel.gift_name;
                downloadModel.filePath = [giftDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@",qyParm_detailModel.gift_id]];
                downloadModel.zipPath = [giftDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.%@",qyParm_detailModel.gift_id, sourceExtension]];
                [needDownloadGiftArray addObject:downloadModel];
                
            }
        }
        
        [self qyFunc_checkGiftNeedDownloadOrUnarchiveWithArray:needDownloadGiftArray qyParm_directory:giftDirectory];
        
        [self qyFunc_checkGiftIconNeedDownloadWithArray:neddDownloadIconArray qyParm_directory:giftIconDirectory];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_checkGiftIconNeedDownloadWithArray:(NSMutableArray *)needDownloadIconArray qyParm_directory:(NSString *)giftIconDirectory {
    return;

    NSArray *giftFileArray = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:giftIconDirectory error:nil];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:needDownloadIconArray];
    
    
    for (YZEDownloadGiftModel *needDownload in templeArray) {
        
        kLog(@"=====所有需要下载的礼物%@---%@", needDownload.gift_id, needDownload.gift_name);
        
        for (NSString *filePath in giftFileArray) {
            
            if ([filePath isEqualToString:needDownload.filePath.lastPathComponent]) {
               
                [needDownloadIconArray removeObject:needDownload];
            }
        }
    }
    

    
    for (YZEDownloadGiftIconModel *needDownload in needDownloadIconArray) {
    
 
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:needDownload.downloadUrl downloadPath:needDownload.filePath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
 
            UIImage *image = [UIImage imageWithContentsOfFile:needDownload.filePath];
            
            UIImage *newimage = [UIImage qyFunc_imageCompressWithSimple:image];
            
            BOOL qyParm_deleteSuceess = [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:needDownload.filePath];
            
            kLog(@"---删除原图%d",qyParm_deleteSuceess);
            
            [QYCLA_CZHFileTool qyFunc_writeGiftIconToFileWithImage:newimage filePath:needDownload.filePath successBlock:^(NSString * _Nonnull newFilePath) {
                
                kLog(@"---保存新图");
            }];
            
            
            kLog(@"下载完成---%@---%@",needDownload.gift_name, needDownload.gift_id);
        }];
    }
   
    
}


- (void)qyFunc_checkGiftNeedDownloadOrUnarchiveWithArray:(NSMutableArray *)needDownloadGiftArray qyParm_directory:(NSString *)giftDirectory {
    return;

    NSArray *giftFileArray = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:giftDirectory error:nil];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:needDownloadGiftArray];
    
    NSMutableArray *needUnarchiveArray = [NSMutableArray array];
    
    for (YZEDownloadGiftModel *needDownload in templeArray) {
        
        for (NSString *filePath in giftFileArray) {
            
             kLog(@"=====所有需要下载的礼物%@---%@---%@", filePath, needDownload.zipPath, needDownload.filePath);
            
            if (([filePath isEqualToString:needDownload.zipPath.lastPathComponent] && [filePath hasSuffix:kHMD("zip")])) {

                
                [needUnarchiveArray addObject:needDownload];
                [needDownloadGiftArray removeObject:needDownload];
            } else {
                
                if ([filePath isEqualToString:needDownload.filePath.lastPathComponent]) {
                    [needDownloadGiftArray removeObject:needDownload];
                
                } else {
                    if ([filePath hasSuffix:@"svga"]) {

                         [needDownloadGiftArray removeObject:needDownload];
                    }
                }
            }
        }
    }
    for (YZEDownloadGiftModel *needDownload in needDownloadGiftArray) {
        
        kLog(@"=====需要下载的礼物%@---%@", needDownload.gift_id, needDownload.gift_name);
        
        [self qyFunc_downGiftWithModel:needDownload];
    }
    
    for (YZEDownloadGiftModel *needUnarchive in needUnarchiveArray) {
        kLog(@"=====需要解压的礼物%@---%@", needUnarchive.gift_id, needUnarchive.gift_name);
        [self OpenZip:needUnarchive.zipPath unzipto:needUnarchive.filePath andDownloadModel:needUnarchive];
    }

    
}



- (void)qyFunc_downGiftWithModel:(YZEDownloadGiftModel *)download {

    [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:download.downloadUrl downloadPath:download.zipPath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
   
        kLog(@"下载完成---%@---%@",download.gift_name, download.gift_id);
        
        if ([filePath.path hasSuffix:kHMD("zip")]) {

            [self OpenZip:[filePath path] unzipto:download.filePath andDownloadModel:download];
        }
    }];

}

- (void)OpenZip:(NSString*)zipPath unzipto:(NSString*)unzipto andDownloadModel:(YZEDownloadGiftModel *)model {
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        
        [SSZipArchive unzipFileAtPath:zipPath toDestination:unzipto delegate:self];

    });
    
}


- (void)zipArchiveWillUnzipArchiveAtPath:(NSString *)path zipInfo:(unz_global_info)zipInfo {
    kLog(@"将要完成！--path=%@--zipInfo=%u=%u=%u", path, zipInfo.number_entry, zipInfo.number_disk_with_CD, zipInfo.size_comment);
    
}

- (void)zipArchiveDidUnzipArchiveAtPath:(NSString *)path zipInfo:(unz_global_info)zipInfo unzippedPath:(NSString *)unzippedPath {
    

    [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:path];
    
    kLog(@"解压完成！--path=%@-%@-zipInfo==%u=%u=%u", path, unzippedPath, zipInfo.number_entry, zipInfo.number_disk_with_CD, zipInfo.size_comment);
}



+ (NSURL *)qyFunc_getGiftSVGADataWithGift_id:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name gift_source:(NSString *)gift_source  {
    
    NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
    
    NSString *extention = [gift_source pathExtension];
    
    NSString *pathComnnent = [NSString stringWithFormat:@"%@.%@", qyParm_gift_id, extention];
    
    NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:pathComnnent];
    
    if ([[NSFileManager defaultManager] fileExistsAtPath:imageFilePath]) {
        return [NSURL fileURLWithPath:imageFilePath];
    } else {
        
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:gift_source downloadPath:imageFilePath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
            
            
            kLog(@"下载完成---%@---%@",qyParm_gift_name, qyParm_gift_id);
        }];
        
        return [NSURL URLWithString:gift_source];
    }
}

@end
