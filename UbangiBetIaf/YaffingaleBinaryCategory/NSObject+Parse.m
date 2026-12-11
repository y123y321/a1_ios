
#import "NSObject+Parse.h"

@implementation NSObject (Parse)

+ (id)qyFunc_modelWithJson:(id)responseObject {
    
    if ([responseObject isKindOfClass:[NSDictionary class]] || [responseObject isKindOfClass:[NSArray class]]) {
        return [self yy_modelWithJSON:responseObject];
    }
    
    return responseObject;
    
}

@end
