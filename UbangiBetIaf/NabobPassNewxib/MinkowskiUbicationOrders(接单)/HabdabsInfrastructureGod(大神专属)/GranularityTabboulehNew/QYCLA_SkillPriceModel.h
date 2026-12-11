
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class XZPriceListModel;

@interface QYCLA_SkillPriceModel : NSObject




@property (nonatomic, copy) NSString *technician_level_level;



@property (nonatomic, copy) NSString *can_use;



@property (nonatomic, copy) NSString *is_selected;



@property (nonatomic, strong) NSArray <XZPriceListModel *> *price_list;



@property (nonatomic, copy) NSString *technician_level_name;

@end

@interface XZPriceListModel : NSObject




@property (nonatomic, copy) NSString *accompany_type;



@property (nonatomic, copy) NSString *skill_price;



@property (nonatomic, copy) NSString *skill_unit_name;

@end

NS_ASSUME_NONNULL_END
