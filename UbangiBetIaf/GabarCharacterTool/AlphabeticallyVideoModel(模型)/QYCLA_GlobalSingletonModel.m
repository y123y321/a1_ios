



#import "QYCLA_GlobalSingletonModel.h"



@implementation YZESetRoomBackgroundModel

+ (instancetype)qyFunc_imageName:(NSString *)imageName type:(NSString *)type {
    
    YZESetRoomBackgroundModel *model = [[YZESetRoomBackgroundModel alloc] init];
    model.imageName = imageName;
    model.type = type;
    
    return model;
}

@end


@implementation YZESetRoomBackgroundBaseModel



@end



@interface QYCLA_GlobalSingletonModel ()

@end

@implementation QYCLA_GlobalSingletonModel

singtonImplement(QYCLA_GlobalSingletonModel);

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_getRoomBackground];
    }
    return self;
}

- (void)qyFunc_getRoomBackground {
    
                   
    
    
}
@end
