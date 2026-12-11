

NSString *const CZHLocalPhotoFolder = @"CZHPhoto";
NSString *const CZHLocalGifFolder = @"CZHGif";
NSString *const CZHLocalMusicFolder = @"CZHMusic";
NSString *const CZHLocalVideoFolder = @"CZHVideo";
NSString *const CZHLocalAudioFolder = @"CZHAudio";
NSString *const CZHLocalGiftFolder = @"CZHGift";
NSString *const CZHLocalGiftIconFolder = @"CZHGiftIcon";
NSString *const CZHLocalGifFaceFolder = @"CZHGifFace";
NSString *const CZHLocalDatabaseFolder = @"CZHDatabase";

#import "QYCLA_CZHFileTool.h"

@implementation QYCLA_CZHFileTool


+ (NSString *)qyFunc_appendTimeStampWithFileName:(NSString *)fileName {
    
    
    
    NSString *newFile = [NSString stringWithFormat:@"%@%@", [NSString qyFunc_getCurrentTimeStamp],fileName];
    
    NSArray * stringArray =[newFile componentsSeparatedByString:@"."];




    NSString *newFileName;
    if (stringArray.count > 0) {
        
        NSString *first = stringArray.firstObject;
        
        first = [first md5String];
        
        if (first.length > 10) {
            first = [first substringWithRange:NSMakeRange(0, 10)];
        }
        
        newFileName = [NSString stringWithFormat:@"%@.%@", first, stringArray.lastObject];
    } else {
        
        fileName = [fileName md5String];
        
        if (fileName.length > 10) {
            fileName = [fileName substringWithRange:NSMakeRange(0, 10)];
        }
        
        newFileName = fileName;
    }
    
    newFileName = [newFileName lowercaseString];
    
    if ([newFileName hasSuffix:kHMD("mov")]) {

        newFileName = [newFileName stringByReplacingOccurrencesOfString:kHMD("mov") withString:kHMD("mp4")];

    }
    
    NSString *string = [NSString stringWithFormat:@"%@", newFileName];
    
    
    return string;
    
    
    
    
}





+ (NSString *)qyFunc_getGiftIconFilePathWithFileName:(NSString *)fileName {
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeGiftIcon];
}

+ (BOOL)qyFunc_IsExistGiftIconFilePathWithFileName:(NSString *)imageFilePath{
    return [[NSFileManager defaultManager] fileExistsAtPath:imageFilePath];
}

+ (NSString *)imageBackPath:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo {
    NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
    
    NSString *extention = [qyParm_gift_logo pathExtension];
    
    NSString *pathComnnent = [NSString stringWithFormat:@"%@%@.%@", qyParm_gift_name, qyParm_gift_id, extention];
    return [giftIconDirectory stringByAppendingPathComponent:pathComnnent];
}


+ (NSString *)qyFunc_GiftIconIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeGiftIcon];
}





+ (NSString *)qyFunc_getGifFaceFilePathWithFileName:(NSString *)fileName {
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeGifFace];
}



+ (NSString *)qyFunc_GifFaceIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeGifFace];
}


+ (NSString *)qyFunc_getNormalPhotoFilePathWithFileName:(NSString *)fileName {
    
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypePhoto];
    
}

+ (NSString *)qyFunc_normalPhotoIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypePhoto];
}

+ (NSString *)qyFunc_getGIFPhotoFilePathWithFileName:(NSString *)fileName {
    
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeGif];
    
}


+ (NSString *)qyFunc_gifIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeGif];
}


+ (NSString *)qyFunc_getVideoFilePathWithFileName:(NSString *)fileName  {
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeVideo];
}


+ (NSString *)qyFunc_videoIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeVideo];
}

+ (NSString *)qyFunc_getAudioFilePathWithFileName:(NSString *)fileName  {
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeAudio];
}

+ (NSString *)qyFunc_audioIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeAudio];
}




+ (NSString *)qyFunc_getMusicFilePathWithFileName:(NSString *)fileName {
    return [self czh_getFilePathWithFileName:fileName fileType:CZHFileToolTypeMusic];
}



+ (NSString *)qyFunc_MusicIsExistInLocalWithFileName:(NSString *)fileName {
    return [self czh_filePathIsExistWithFileName:fileName fileType:CZHFileToolTypeMusic];
}


+ (NSString *)czh_getFilePathWithFileName:(NSString *)fileName fileType:(CZHFileToolType)fileType {
    
    NSString *path = [self qyFunc_getDirectoryWithFileType:fileType];
    
    return [path stringByAppendingPathComponent:fileName];
}

+ (NSString *)czh_filePathIsExistWithFileName:(NSString *)fileName fileType:(CZHFileToolType)fileType {
    
    return [self czh_fileIsExistWithFileType:fileType fileName:fileName];
}


+ (NSString *)qyFunc_getDirectoryWithFileType:(CZHFileToolType)fileType {
    
    return [self czh_needGetDirectoryWithFileType:fileType isNeeded:YES];
}



+ (NSString *)czh_fileIsExistWithFileType:(CZHFileToolType)fileType fileName:(NSString *)fileName {
    NSString *path = [self czh_needGetDirectoryWithFileType:fileType isNeeded:NO];
    
    NSString *fullPath = [path stringByAppendingPathComponent:fileName];
    
    BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:fullPath];
    
    if (qyParm_isExist == YES) {
        return fullPath;
    } else {
        return @"";




    }
    
}


+ (NSString *)czh_needGetDirectoryWithFileType:(CZHFileToolType)fileType isNeeded:(BOOL)isNeeded {
    NSString *directoryName;
    switch (fileType) {
        case CZHFileToolTypePhoto:
            directoryName = CZHLocalPhotoFolder;
            break;
        case CZHFileToolTypeGif:
            directoryName = CZHLocalGifFolder;
            break;
        case CZHFileToolTypeMusic:
            directoryName = CZHLocalMusicFolder;
            break;
        case CZHFileToolTypeVideo:
            directoryName = CZHLocalVideoFolder;
            break;
        case CZHFileToolTypeAudio:
            directoryName = CZHLocalAudioFolder;
            break;
        case CZHFileToolTypeGift:
            directoryName = CZHLocalGiftFolder;
            break;
        case CZHFileToolTypeGiftIcon:
            directoryName = CZHLocalGiftIconFolder;
            break;
        case CZHFileToolTypeGifFace:
            directoryName = CZHLocalGifFaceFolder;
            break;
        case CZHFileToolTypeDatabase:
            directoryName = CZHLocalDatabaseFolder;
            break;
    }
    
    NSString *documentDir = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0];
    NSString *filePath = [NSString stringWithFormat:@"%@/%@",documentDir, directoryName];
    BOOL qyParm_isExist =  [[NSFileManager defaultManager]fileExistsAtPath:filePath];
    if (!qyParm_isExist) {
        if (isNeeded == YES) {
            [[NSFileManager defaultManager] createDirectoryAtPath:filePath withIntermediateDirectories:YES attributes:nil error:nil];
            return filePath;
        } else {
            return @"";
        }
    } else {
        return filePath;
    }
    
}

+ (void)qyFunc_writeGiftIconToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock {
    [self qyFunc_writeGiftIconToFileWithImage:image filePath:filePath successBlock:successBlock qyFiaHandler:^{
        
    }];
}


+ (void)qyFunc_writeGiftIconToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler {
    
    NSData *imageData = UIImagePNGRepresentation(image);
    
    [imageData writeToFile:filePath atomically:YES];

    BOOL success = [imageData writeToFile:filePath atomically:NO];
    if (success == YES) {
        
        kLog(@"uploadFilePath : %@", filePath);
        
        if (successBlock) {
            successBlock(filePath);
        }
    } else {
        if (qyFiaHandler) {
            qyFiaHandler();
        }
    }
    
}


+ (void)qyFunc_writeGifFaceToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock {
    [self qyFunc_writeGiftFaceToFileWithImage:image filePath:filePath successBlock:successBlock qyFiaHandler:^{
        
    }];
}

+ (void)qyFunc_writeGiftFaceToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler {
    
    NSData *imageData = UIImagePNGRepresentation(image);
    
    [imageData writeToFile:filePath atomically:YES];
    
    BOOL success = [imageData writeToFile:filePath atomically:NO];
    if (success == YES) {
        
        kLog(@"uploadFilePath : %@", filePath);
        
        if (successBlock) {
            successBlock(filePath);
        }
    } else {
        if (qyFiaHandler) {
            qyFiaHandler();
        }
    }
    
}

+ (void)qyFunc_writeImageToFileWithImage:(UIImage *)image imageFileName:(NSString *)imageFileName successBlock:(nonnull void (^)(NSString * _Nonnull))successBlock {
    
    [self qyFunc_writeImageToFileWithImage:image imageFileName:imageFileName successBlock:successBlock qyFiaHandler:^{
        
    }];
    
}

+ (NSData *)compressImageQuality:(UIImage *)image toByte:(NSInteger)maxLength {
    CGFloat compression = 1;
    NSData *data = UIImageJPEGRepresentation(image, compression);
    if (data.length < maxLength)
        return data;
    CGFloat max = 1; CGFloat min = 0;
    for (int i = 0; i < 6; ++i) {
        compression = (max + min) / 2;
        data = UIImageJPEGRepresentation(image, compression);
        if (data.length < maxLength * 0.9) {
            min = compression;
        } else if (data.length > maxLength) {
            max = compression;
        } else {
            break;
        }
    }
//    UIImage *resultImage = [UIImage imageWithData:data];
    return data;
}


+ (void)qyFunc_writeImageToFileWithImage:(UIImage *)image imageFileName:(NSString *)imageFileName successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler {
    imageFileName = [QYCLA_CZHFileTool qyFunc_appendTimeStampWithFileName:imageFileName];
    
//    NSData *imageData = UIImageJPEGRepresentation(image, 0.5);
    NSData *imageData = [self compressImageQuality:image toByte:204800];
    NSString *newFilePath = [QYCLA_CZHFileTool qyFunc_getNormalPhotoFilePathWithFileName:imageFileName];
    BOOL success = [imageData writeToFile:newFilePath atomically:NO];
    if (success == YES) {
        
        kLog(@"uploadFilePath : %@", newFilePath);
        
        if (successBlock) {
            successBlock(newFilePath);
        }
    } else {
        if (qyFiaHandler) {
            qyFiaHandler();
        }
    }
}


+ (void)qyFunc_writeVideoToFileVideoFileName:(NSString *)videoFileName qyParm_localPath:(NSString *)qyParm_localPath successBlock:(nonnull void (^)(NSString * _Nonnull))successBlock {
    [self qyFunc_writeVideoToFileVideoFileName:videoFileName qyParm_localPath:qyParm_localPath successBlock:successBlock qyFiaHandler:^{
        
    }];
}


+ (void)qyFunc_writeVideoToFileVideoFileName:(NSString *)videoFileName qyParm_localPath:(NSString *)qyParm_localPath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler {
    videoFileName = [QYCLA_CZHFileTool qyFunc_appendTimeStampWithFileName:videoFileName];
    NSString *newFilePath = [QYCLA_CZHFileTool qyFunc_getVideoFilePathWithFileName:videoFileName];
    NSFileManager * fileManager = [NSFileManager defaultManager];
    
    NSError *error;
    BOOL success = [fileManager moveItemAtPath:qyParm_localPath toPath:newFilePath error:&error];
    
    if (success) {
        
        if (successBlock) {
            successBlock(newFilePath);
        }
        
    } else {
        kLog(@"--%@", error);
        
        
        
        if (qyFiaHandler) {
            qyFiaHandler();
        }
        
    }
}


+ (void)qyFunc_writeMusicToFileWithData:(NSData *)data filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock {
    [self qyFunc_writeMusicToFileWithData:data filePath:filePath successBlock:successBlock qyFiaHandler:^{
        
    }];
}
+ (void)qyFunc_writeMusicToFileWithData:(NSData *)data filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler {

    BOOL isSuccess = [data writeToFile:filePath atomically:YES];
    
    if (isSuccess) {
        kLog(@"保存成功%@",filePath);
        
        if (successBlock) {
            successBlock(filePath);
        }
        
    } else {
        if (qyFiaHandler) {
            qyFiaHandler();
        }
        
        kLog(@"保存失败");
        
    }
    
}


+ (void)qyFunc_getLocalCacheSizeHandler:(void (^)(NSString *size))sizeHandler {
    
    dispatch_async(dispatch_get_global_queue(0, 0), (^ {
        
        CGFloat folderSize = 0.0;
        
        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
        NSString *path = [paths objectAtIndex:0];
        
        NSString *photoFolderPath = [path stringByAppendingPathComponent:CZHLocalPhotoFolder];
        folderSize += [self czh_calculateFolderSizeWithFolderPath:photoFolderPath];
        
        NSString *audioFolderPath = [path stringByAppendingPathComponent:CZHLocalAudioFolder];
        folderSize += [self czh_calculateFolderSizeWithFolderPath:audioFolderPath];
        
        NSString *gifFolderPath = [path stringByAppendingPathComponent:CZHLocalGifFolder];
        folderSize += [self czh_calculateFolderSizeWithFolderPath:gifFolderPath];
        
        NSString *videoFolderPath = [path stringByAppendingPathComponent:CZHLocalVideoFolder];
        folderSize += [self czh_calculateFolderSizeWithFolderPath:videoFolderPath];
        
        NSString *giftIconFolderPath = [path stringByAppendingPathComponent:CZHLocalGiftIconFolder];
        folderSize += [self czh_calculateFolderSizeWithFolderPath:giftIconFolderPath];
        

        NSString *tempPath = NSTemporaryDirectory();
        folderSize += [self czh_calculateFolderSizeWithFolderPath:tempPath];
        
        NSString *cachachPath = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject;
        folderSize += [self czh_calculateFolderSizeWithFolderPath:cachachPath];
        
        
        
        
        CGFloat sizeM = folderSize /1000.0/1000.0;
        
        NSString *string;
        if (sizeM >= 1) {
            
            string = [NSString stringWithFormat:kHMD("%.0fM"), sizeM];

        }else {
            
            string = [NSString stringWithFormat:kHMD("%.0fK"), sizeM * 1000];

        }
        
        dispatch_async(dispatch_get_main_queue(), ^{
            if (sizeHandler) {
                sizeHandler(string);
            }
        });
    }));
}

+ (CGFloat)czh_calculateFolderSizeWithFolderPath:(NSString *)folderPath {
    
    CGFloat folderSize = 0;
    
    NSArray *files = [[NSFileManager defaultManager] subpathsAtPath:folderPath];
    
    kLog(@"文件数：%ld",files.count);
    
    for(NSString *path in files) {
        
        NSString*filePath = [folderPath stringByAppendingString:[NSString stringWithFormat:@"/%@",path]];
        
        folderSize += [[NSFileManager defaultManager]attributesOfItemAtPath:filePath error:nil].fileSize;
    }
    
    
    return folderSize;
}


+ (void)qyFunc_clearLocalCache {
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        
        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
        NSString *path = [paths objectAtIndex:0];
        
        
        NSString *photoFolderPath = [path stringByAppendingPathComponent:CZHLocalPhotoFolder];
        [self czh_clearCacheWithFolderPath:photoFolderPath];
        
        NSString *audioFolderPath = [path stringByAppendingPathComponent:CZHLocalAudioFolder];
        [self czh_clearCacheWithFolderPath:audioFolderPath];
        
        NSString *gifFolderPath = [path stringByAppendingPathComponent:CZHLocalGifFolder];
        [self czh_clearCacheWithFolderPath:gifFolderPath];
        
        NSString *videoFolderPath = [path stringByAppendingPathComponent:CZHLocalVideoFolder];
        [self czh_clearCacheWithFolderPath:videoFolderPath];
        
        
        NSString *giftIconFolderPath = [path stringByAppendingPathComponent:CZHLocalGiftIconFolder];
        [self czh_clearCacheWithFolderPath:giftIconFolderPath];
        
        NSString *tempPath = NSTemporaryDirectory();
        [self czh_clearCacheWithFolderPath:tempPath];
        
        NSString *cachachPath = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject;
        [self czh_clearCacheWithFolderPath:cachachPath];
        
    });
    
    
}

+ (void)czh_clearCacheWithFolderPath:(NSString *)folderPath {
    
    NSArray *files = [[NSFileManager defaultManager] subpathsAtPath:folderPath];
    
    kLog(@"文件数：%ld",[files count]);
    for(NSString *subPath in files){
        
        
        NSString *path = [folderPath stringByAppendingString:[NSString stringWithFormat:@"/%@",subPath]];
        
        [self qyFunc_deleteFileWithPath:path];
    }
    
}

+ (BOOL)qyFunc_deleteFileWithPath:(NSString *)path {
    
    NSError*error;
    if([[NSFileManager defaultManager] fileExistsAtPath:path])
    {
        BOOL qyParm_isRemove = [[NSFileManager defaultManager] removeItemAtPath:path error:&error];
        if(qyParm_isRemove) {
            kLog(@"清除成功");
            return YES;
        }else{
            kLog(@"清除失败");
            return NO;
        }
    }
    return NO;
}


@end
