

#import <Foundation/Foundation.h>
#import "XZEnumHeader.h"

#define XZCALLVM [QYCLA_CallViewModel sharedCallVM]

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CallViewModel : NSObject


+ (instancetype)sharedCallVM;


- (void)xz_CallToUserId:(NSString *)userId qySucHandler:(void (^)(id  result))successHandler;


- (void)xz_RefuseCallId:(NSString *)callId RefuseType:(XZHangupType)refuseType qySucHandler:(void (^)(id  result))successHandler;


- (void)xz_AnswerCallId:(NSString *)callId qySucHandler:(void (^)(id  result))successHandler;


- (void)xz_CallBegainId:(NSString *)callId qySucHandler:(void (^)(id  result))successHandler;


- (void)xz_CallHeaderBeatId:(NSString *)callId isAfter:(BOOL)isAfter qySucHandler:(void (^)(id _Nonnull))successHandler;


@end

NS_ASSUME_NONNULL_END
