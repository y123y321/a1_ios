
#import <Foundation/Foundation.h>

@class QYCLA_BaseGiftDetailModel;

@interface JPGiftModel : NSObject

@property(nonatomic,copy)NSString *userIcon;

@property(nonatomic,copy)NSString *userName;

@property(nonatomic,copy)NSString *sendUserName;

@property(nonatomic,copy)NSString *current_time;

@property (nonatomic, assign) NSInteger single_duration;

@property(nonatomic,copy)NSString *giftName;

@property(nonatomic,copy)NSString *giftImage;

@property(nonatomic,copy)NSString *giftGifImage;

@property(nonatomic,assign) NSInteger defaultCount;

@property(nonatomic,assign) NSInteger sendCount;

@property(nonatomic,copy)NSString *giftId;

@property(nonatomic,copy)NSString *giftKey;

@property(nonatomic,copy)NSString *treasure_name;
@property(nonatomic,copy)NSString *treasure_icon;
@property(nonatomic,copy)NSString *treasure_number;


@property(nonatomic,copy)NSString *bxKey;

@property(nonatomic,copy)NSString *detailModel;
@property(nonatomic,copy)NSDictionary *data;



@property(nonatomic,assign)NSInteger treasure_float_creen_time;


@end


