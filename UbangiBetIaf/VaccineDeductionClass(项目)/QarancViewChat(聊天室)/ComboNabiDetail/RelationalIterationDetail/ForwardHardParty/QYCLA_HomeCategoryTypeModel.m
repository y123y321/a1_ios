



#import "QYCLA_HomeCategoryTypeModel.h"



@implementation QYCLA_HomeCategoryTypeModel

+ (instancetype)qyFunc_modelWihTitle:(NSString *)title location:(NSString *)location category:(NSString *)category {
    
    QYCLA_HomeCategoryTypeModel *model = [[QYCLA_HomeCategoryTypeModel alloc] init];
    model.title = title;
    model.location = location;
    model.category = category;
    
    return model;
    
}

YYCodingImplementation
@end
