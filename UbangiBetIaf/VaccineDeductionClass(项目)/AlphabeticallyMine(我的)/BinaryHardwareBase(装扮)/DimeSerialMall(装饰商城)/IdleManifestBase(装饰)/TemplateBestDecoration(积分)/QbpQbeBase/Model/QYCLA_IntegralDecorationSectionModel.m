



#import "QYCLA_IntegralDecorationSectionModel.h"
#import "QYCLA_DecorationBaseModel.h"
@implementation QYCLA_IntegralDecorationSectionModel

+ (instancetype)qyFunc_modelWithArray:(NSArray <QYCLA_DecorationBaseModel *> *)listModel title:(NSString *)title type:(YZEIntegralDecorationSectionType)type {
    
    QYCLA_IntegralDecorationSectionModel *model = [[QYCLA_IntegralDecorationSectionModel alloc] init];
    model.listModel = listModel;
    model.title = title;
    model.type = type;
    return model;
}

@end
