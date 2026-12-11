
#import "QYCLA_ConvertAudioFile.h"
#import <lame/lame.h>

@interface QYCLA_ConvertAudioFile ()
@property (nonatomic, assign) BOOL stopRecord;
@property (nonatomic, assign) BOOL isSleep;
@end

@implementation QYCLA_ConvertAudioFile




+ (instancetype)sharedInstance {
    static QYCLA_ConvertAudioFile *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[QYCLA_ConvertAudioFile alloc] init];
    });
    return instance;
}




- (void)qyParm_conventToMp3WithCafFilePath:(NSString *)cafFilePath
                        mp3FilePath:(NSString *)mp3FilePath
                         sampleRate:(int)sampleRate
                           qyParm_callback:(void(^)(BOOL result))qyParm_callback
{
    
        kLog(@"convert begin!!");
    __weak typeof(self) weakself = self;
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{

        weakself.stopRecord = NO;
    
        @try {
            
            int read, write;
            
            FILE *pcm = fopen([cafFilePath cStringUsingEncoding:NSASCIIStringEncoding], "rb");
            FILE *mp3 = fopen([mp3FilePath cStringUsingEncoding:1], "wb");  
            
            const int PCM_SIZE = 8192;
            const int MP3_SIZE = 8192;
            short int pcm_buffer[PCM_SIZE * 2];
            unsigned char mp3_buffer[MP3_SIZE];
            
            lame_t lame = lame_init();
            lame_set_in_samplerate(lame, sampleRate);
            lame_set_VBR(lame, vbr_default);
            lame_init_params(lame);
            
            long qyParm_curpos;
            BOOL qyParm_isSkipPCMHeader = NO;
            
            do {
                qyParm_curpos = ftell(pcm);
                long qyParm_startPos = ftell(pcm);
                fseek(pcm, 0, SEEK_END);
                long qyParm_endPos = ftell(pcm);
                long length = qyParm_endPos - qyParm_startPos;
                fseek(pcm, qyParm_curpos, SEEK_SET);
                
                if (length > PCM_SIZE * 2 * sizeof(short int)) {
                    
                    if (!qyParm_isSkipPCMHeader) {
                        fseek(pcm, 4 * 1024, SEEK_CUR);
                        qyParm_isSkipPCMHeader = YES;
                        kLog(@"skip pcm file header !!!!!!!!!!");
                    }
                    
                    read = (int)fread(pcm_buffer, 2 * sizeof(short int), PCM_SIZE, pcm);
                    write = lame_encode_buffer_interleaved(lame, pcm_buffer, read, mp3_buffer, MP3_SIZE);
                    fwrite(mp3_buffer, write, 1, mp3);
                    kLog(@"read %d bytes", write);
                    weakself.isSleep = NO;
                } else {
                    weakself.isSleep = YES;
                    kLog(@"sleep");
                }
                
            } while (!weakself.stopRecord || !weakself.isSleep);
            
            read = (int)fread(pcm_buffer, 2 * sizeof(short int), PCM_SIZE, pcm);
            write = lame_encode_flush(lame, mp3_buffer, MP3_SIZE);

            kLog(@"read %d bytes and flush to mp3 file", write);
            lame_mp3_tags_fid(lame, mp3);

            lame_close(lame);
            fclose(mp3);
            fclose(pcm);
        }
        @catch (NSException *exception) {
            kLog(@"%@", [exception description]);
            if (qyParm_callback) {
                qyParm_callback(NO);
            }
        }
        @finally {
            if (qyParm_callback) {
                qyParm_callback(YES);
            }
            kLog(@"convert mp3 finish!!! %@", mp3FilePath);
        }
    });

}




- (void)qyParm_sendEndRecord {
    self.stopRecord = YES;
}





+ (void)qyParm_conventToMp3WithCafFilePath:(NSString *)cafFilePath
                        mp3FilePath:(NSString *)mp3FilePath
                         sampleRate:(int)sampleRate
                           qyParm_callback:(void(^)(BOOL result))qyParm_callback
{
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        
        @try {
            int read, write;
            
            FILE *pcm = fopen([cafFilePath cStringUsingEncoding:1], "rb");  
            fseek(pcm, 4*1024, SEEK_CUR);                                   
            FILE *mp3 = fopen([mp3FilePath cStringUsingEncoding:1], "wb+");  
            
            const int PCM_SIZE = 8192;
            const int MP3_SIZE = 8192;
            short int pcm_buffer[PCM_SIZE*2];
            unsigned char mp3_buffer[MP3_SIZE];
            
            lame_t lame = lame_init();
            lame_set_num_channels(lame,2);
            lame_set_in_samplerate(lame, sampleRate);
            lame_set_VBR(lame, vbr_default);
            lame_init_params(lame);
            
            do {
                
                read = (int)fread(pcm_buffer, 2*sizeof(short int), PCM_SIZE, pcm);
                if (read == 0) {
                write = lame_encode_flush(lame, mp3_buffer, MP3_SIZE);

                } else {
                    write = lame_encode_buffer_interleaved(lame, pcm_buffer, read, mp3_buffer, MP3_SIZE);
                }
                
                fwrite(mp3_buffer, write, 1, mp3);

            } while (read != 0);

            lame_mp3_tags_fid(lame, mp3);

            lame_close(lame);
            fclose(mp3);
            fclose(pcm);
        }
        @catch (NSException *exception) {
            kLog(@"%@",[exception description]);
            if (qyParm_callback) {
                qyParm_callback(NO);
            }
        }
        @finally {
            kLog(@"-----\n  MP3生成成功: %@   -----  \n", mp3FilePath);
            if (qyParm_callback) {
                qyParm_callback(YES);
            }
        }
    });
}

@end
