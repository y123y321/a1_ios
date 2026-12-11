

#import <Foundation/Foundation.h>

@protocol CZHRecordToolDelegate <NSObject>




- (void)czh_prepareToRecording;




- (void)czh_recording;




- (void)czh_recordingFailed:(NSString *)failedMessage;

@end

@interface QYCLA_CZHRecordTool : NSObject

@property (nonatomic,copy, readonly) NSString *qyParm_recordPath;
@property (nonatomic,assign) BOOL isRecording;
@property (nonatomic, weak) id<CZHRecordToolDelegate> delegate;
+ (instancetype)shareInstance;




- (void)czh_beginRecordWithRecordPath:(NSString *)qyParm_recordPath;




- (void)czh_endRecord;




- (void)czh_pauseRecord;




- (void)czh_deleteRecord;




- (float)czh_updateLevels;

@end
