

#import <Foundation/Foundation.h>

@interface QYCLA_CZHFileManager : NSObject


+ (NSString *)czh_folderPath;
+ (NSString *)czh_filePath;
+ (BOOL)czh_removeFile:(NSString *)filePath;
+ (NSString *)czh_convertWavtoAMRWithVoiceFilePath:(NSString *)voiceFilePath;
+ (NSString *)czh_saveWavWithVoiceUrl:(NSString *)qyParm_voiceUrl;

+ (NSString *)czh_convertAMRToWavWithVoiceLocalFileUrl:(NSString *)qyParm_voiceUrl;
+ (NSString *)czh_convertAMRToWavWithVoiceFilePath:(NSString *)voiceFilePath;
+ (NSString *)czh_convertAMRToWavWithVoiceUrl:(NSString *)qyParm_voiceUrl;
+ (NSString *)czh_voiceUrlIsExistInLocalWithLastPathComponent:(NSString *)lastPathComponent;


+ (NSString *)czh_fileSizeAtPath:(NSString*)filePath;


@end
