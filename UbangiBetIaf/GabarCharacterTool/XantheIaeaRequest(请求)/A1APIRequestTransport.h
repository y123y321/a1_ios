#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^A1APICompletion)(NSDictionary * _Nullable response, NSError * _Nullable error);

@interface A1APIRequestTransport : NSObject

+ (instancetype)sharedInstance;
- (void)sendPath:(NSString *)path
      parameters:(NSDictionary *)parameters
      completion:(A1APICompletion)completion;
- (void)cancelRequests;

@end

NS_ASSUME_NONNULL_END
