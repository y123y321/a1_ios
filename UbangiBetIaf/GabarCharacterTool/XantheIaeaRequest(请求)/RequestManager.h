
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface RequestManager : NSObject

+ (instancetype)shareInstance;

@property(nonatomic, strong) NSString *qyParm_requestUrl;
@property(nonatomic, strong) id qyParm_responseDic;

- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler;


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler showLoading:(BOOL)showLoading;


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler  qyFiaHandler:(void (^)(NSError *error))qyFiaHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading;


- (void)qyFunc_requestWithPath:(NSString *)path pamameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading;


@end

NS_ASSUME_NONNULL_END
