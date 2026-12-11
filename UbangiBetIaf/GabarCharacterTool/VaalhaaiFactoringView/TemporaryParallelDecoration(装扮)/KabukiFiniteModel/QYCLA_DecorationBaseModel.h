



#import <Foundation/Foundation.h>
#import "QYCLA_BubbleGifModel.h"
#import "QYCLA_HS_DecorateConfigure.h"
NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_DecorationBaseModel : NSObject

@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *ornament_name;
@property (nonatomic, copy) NSString *ornament_static_img;
@property (nonatomic, copy) NSString *ornament_source;
@property (nonatomic, copy) NSString *ornament_9patch;
@property (nonatomic, copy) NSString *ornament_sale_coin;
@property (nonatomic, copy) NSString *ornament_effective_day;
@property (nonatomic, copy) NSString *ornament_id;
@property (nonatomic, copy) NSString *ornament_category;
@property (nonatomic, copy) NSString *ornament_sale_score;
@property (nonatomic, copy) NSString *ornament_buy_category;
@property (nonatomic, copy) NSString *ornament_svga_source;
@property (nonatomic, copy) NSString *ornament_mp4_source;

@property (nonatomic, copy) NSString *activity_target_info;

@property (nonatomic, copy) NSString *ornament_subtitle;

@property (nonatomic, copy) NSString *show_time;
@property (nonatomic, strong) QYCLA_BubbleGifModel *bobble_gif_list;

@property (nonatomic, assign) HSDecorationCate cate;

@end



@interface YZENobilityAvatarListModel: NSObject
@property (nonatomic ,copy)NSString * title_name;
@property (nonatomic ,copy)NSArray<QYCLA_DecorationBaseModel *> * item;
@property (nonatomic ,copy)NSString * category;
@property (nonatomic ,copy)NSString * subtitle_name;
@end


NS_ASSUME_NONNULL_END
