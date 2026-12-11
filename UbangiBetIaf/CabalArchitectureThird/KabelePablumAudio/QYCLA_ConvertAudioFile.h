
#import <Foundation/Foundation.h>

@interface QYCLA_ConvertAudioFile : NSObject





+ (instancetype)sharedInstance;




- (void)qyParm_conventToMp3WithCafFilePath:(NSString *)cafFilePath
                        mp3FilePath:(NSString *)mp3FilePath
                         sampleRate:(int)sampleRate
                           qyParm_callback:(void(^)(BOOL result))qyParm_callback;




- (void)qyParm_sendEndRecord;



+ (void)qyParm_conventToMp3WithCafFilePath:(NSString *)cafFilePath
                        mp3FilePath:(NSString *)mp3FilePath
                         sampleRate:(int)sampleRate
                           qyParm_callback:(void(^)(BOOL result))qyParm_callback;

@end
