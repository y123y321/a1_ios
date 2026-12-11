
#import "QYCLA_VoiceCardRecordModel.h"

@implementation QYCLA_VoiceCardRecordModel


+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("voice_word") : [YZEVoiceCardRecordWordModel class],

             @"topic" : [YZEVoiceCardRecordTopicModel class]};
}

@end


@implementation YZEVoiceCardRecordWordModel

@end

@implementation YZEVoiceCardRecordTopicModel

@end
