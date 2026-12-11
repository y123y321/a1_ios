
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

#define LogTool [QYCLA_WLogUpTool sharedInstance]


@interface QYCLA_WLogUpTool : NSObject

+ (instancetype)sharedInstance ;

- (void)insertLogData:(NSString *)action withDic:(NSDictionary *)parm;


- (void)uploadLogData:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END
