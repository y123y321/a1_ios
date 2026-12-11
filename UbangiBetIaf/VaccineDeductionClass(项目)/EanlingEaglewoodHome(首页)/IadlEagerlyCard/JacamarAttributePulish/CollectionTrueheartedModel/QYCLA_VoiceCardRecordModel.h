
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class YZEVoiceCardRecordWordModel,YZEVoiceCardRecordTopicModel;
@interface QYCLA_VoiceCardRecordModel : NSObject


@property (nonatomic, strong) NSArray <YZEVoiceCardRecordWordModel *>*voice_word;
@property (nonatomic, strong) NSArray <YZEVoiceCardRecordTopicModel *>*topic;
@end


@interface YZEVoiceCardRecordWordModel : NSObject

@property (nonatomic, copy) NSString *voice_word_id;
@property (nonatomic, copy) NSString *voice_word_title;
@property (nonatomic, copy) NSString *voice_word_value;
@end

@interface YZEVoiceCardRecordTopicModel : NSObject
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *topic_id;
@property (nonatomic, copy) NSString *topic_name;

@end

NS_ASSUME_NONNULL_END
