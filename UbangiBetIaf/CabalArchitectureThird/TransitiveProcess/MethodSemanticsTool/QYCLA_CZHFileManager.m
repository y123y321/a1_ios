

#define LOCAL_AUDIO_FOLDER @"CZHVoice"

#import "QYCLA_CZHFileManager.h"
#import "QYCLA_amrFileCodec.h"

@implementation QYCLA_CZHFileManager

+ (NSString *)czh_filePath {
    NSString *path = [QYCLA_CZHFileManager czh_folderPath];
    NSString *fileName = [QYCLA_CZHFileManager czh_fileName];
    return [path stringByAppendingPathComponent:fileName];
}

+ (NSString *)czh_fileName {
    NSString *fileName = [NSString stringWithFormat:kHMD("czh_voice_%lld.wav"),(long long)[NSDate timeIntervalSinceReferenceDate]];

    return fileName;
}

+ (NSString *)czh_folderPath {
    NSString *documentDir = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0];
    NSString *cwFolderPath = [NSString stringWithFormat:@"%@/%@",documentDir, LOCAL_AUDIO_FOLDER];
    BOOL isExist =  [[NSFileManager defaultManager]fileExistsAtPath:cwFolderPath];
    if (!isExist) {
        [[NSFileManager defaultManager] createDirectoryAtPath:cwFolderPath withIntermediateDirectories:YES attributes:nil error:nil];
    }
    return cwFolderPath;
}





+ (NSString *)czh_convertWavtoAMRWithVoiceFilePath:(NSString *)voiceFilePath{
    return voiceFilePath;
    NSData *data = [NSData dataWithContentsOfFile:voiceFilePath];
    
    data = EncodeWAVEToAMR(data,1,16);
    
    NSString *amrFilePath = [voiceFilePath stringByReplacingOccurrencesOfString:@"wav" withString:@"amr"];

    
    BOOL isSuccess=[data writeToURL:[NSURL fileURLWithPath:amrFilePath] atomically:YES];
    
    if (isSuccess) {
        kLog(@"CDPAudioRecorder转换为amr格式成功,大小为%@",[self czh_fileSizeAtPath:amrFilePath]);
    }
    return amrFilePath;
}

+ (NSString *)czh_saveWavWithVoiceUrl:(NSString *)qyParm_voiceUrl {
    
    NSData *data = [NSData dataWithContentsOfURL:[NSURL URLWithString:qyParm_voiceUrl]];
    
    NSString *folderPath = [QYCLA_CZHFileManager czh_folderPath];
    
    NSString *wavPath = [folderPath stringByAppendingPathComponent:[qyParm_voiceUrl lastPathComponent]];
    
    BOOL isSuccess = [data writeToFile:wavPath atomically:YES];
    
    if (isSuccess) {
        kLog(@"保存成功%@",wavPath);
        return wavPath;
    } else {
        kLog(@"保存失败");
        return @"";

    }
}
+ (NSString *)czh_convertAMRToWavWithVoiceFilePath:(NSString *)voiceFilePath {
    NSData *data = [NSData dataWithContentsOfFile:voiceFilePath];
    
    data = DecodeAMRToWAVE(data);
    
    NSString *folderPath = [QYCLA_CZHFileManager czh_folderPath];
    
    NSString *lastPathComponent = [voiceFilePath lastPathComponent];
    
    lastPathComponent = [lastPathComponent stringByReplacingOccurrencesOfString:@"amr" withString:@"wav"];

    
    NSString *wavPath = [folderPath stringByAppendingPathComponent:lastPathComponent];

    BOOL isSuccess = [data writeToFile:wavPath atomically:YES];
    
    if (isSuccess) {
        kLog(@"保存成功%@",wavPath);
        return wavPath;
    } else {
        kLog(@"保存失败");
        return @"";

    }
}


+ (NSString *)czh_convertAMRToWavWithVoiceLocalFileUrl:(NSString *)qyParm_voiceUrl {
    
    NSData *data = [NSData dataWithContentsOfURL:[NSURL fileURLWithPath:qyParm_voiceUrl]];
    
    data = DecodeAMRToWAVE(data);
    
    NSString *folderPath = [QYCLA_CZHFileManager czh_folderPath];
    
    NSString *lastPathComponent = [qyParm_voiceUrl lastPathComponent];
    
    lastPathComponent = [lastPathComponent stringByReplacingOccurrencesOfString:@"amr" withString:@"wav"];

    
    NSString *wavPath = [folderPath stringByAppendingPathComponent:lastPathComponent];

    
    BOOL isSuccess = [data writeToFile:wavPath atomically:YES];
    
    if (isSuccess) {
        kLog(@"保存成功%@",wavPath);
        return wavPath;
    } else {
        kLog(@"保存失败");
        return @"";

    }
}


+ (NSString *)czh_convertAMRToWavWithVoiceUrl:(NSString *)qyParm_voiceUrl {
    
    NSData *data = [NSData dataWithContentsOfURL:[NSURL URLWithString:qyParm_voiceUrl]];
    
    data = DecodeAMRToWAVE(data);
    
    NSString *folderPath = [QYCLA_CZHFileManager czh_folderPath];
    
    NSString *lastPathComponent = [qyParm_voiceUrl lastPathComponent];
    
    lastPathComponent = [lastPathComponent stringByReplacingOccurrencesOfString:@"amr" withString:@"wav"];

    
    NSString *wavPath = [folderPath stringByAppendingPathComponent:lastPathComponent];

    
    BOOL isSuccess = [data writeToFile:wavPath atomically:YES];
    
    if (isSuccess) {
        kLog(@"保存成功%@",wavPath);
        return wavPath;
    } else {
        kLog(@"保存失败");
        return @"";

    }
}


+ (NSString *)czh_voiceUrlIsExistInLocalWithLastPathComponent:(NSString *)lastPathComponent {
    
    NSString *folderPath = [QYCLA_CZHFileManager czh_folderPath];
    
    NSString *wavPath = [folderPath stringByAppendingPathComponent:lastPathComponent];
    
    if ([lastPathComponent hasSuffix:@"amr"]) {

        
        wavPath = [wavPath stringByReplacingOccurrencesOfString:@"amr" withString:@"wav"];

    }
    
    BOOL isSuccess = [[NSFileManager defaultManager] fileExistsAtPath:wavPath];
    
    if (isSuccess) {
        kLog(@"已经存在本地路径%@", wavPath);
        return wavPath;
    } else {
        kLog(@"音频本地不存在");
        return @"";

    }
    
}


+ (NSString *)czh_fileSizeAtPath:(NSString*)filePath{
    unsigned long long size=0;
    
    NSFileManager* manager =[NSFileManager defaultManager];
    if ([manager fileExistsAtPath:filePath]){
        size=[[manager attributesOfItemAtPath:filePath error:nil] fileSize];
        
        if (size >=pow(10,9)) {
            return [NSString stringWithFormat:kHMD("%.2fGB"),size/pow(10,9)];

        } else if (size>=pow(10,6)) {
            return [NSString stringWithFormat:kHMD("%.2fMB"),size/pow(10,6)];

        } else if (size >=pow(10,3)) {
            return [NSString stringWithFormat:kHMD("%.2fKB"),size/pow(10,3)];

        } else {
            return [NSString stringWithFormat:kHMD("%zdB"),size];

        }
    }
    return @"0";

}

+ (BOOL)czh_removeFile:(NSString *)filePath{
    
    if (![[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        return YES;
    }
    
    
    BOOL success = [[NSFileManager defaultManager] removeItemAtPath:filePath error:nil];
    
    if (success) {
        kLog(@"--%@移除了", filePath);
        return YES;
    } else {
        return NO;
    }
}

@end
