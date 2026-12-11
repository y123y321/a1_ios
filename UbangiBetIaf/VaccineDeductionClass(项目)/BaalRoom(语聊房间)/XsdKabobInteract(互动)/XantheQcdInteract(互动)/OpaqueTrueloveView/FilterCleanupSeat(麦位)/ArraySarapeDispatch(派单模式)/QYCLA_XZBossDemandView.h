
#import <UIKit/UIKit.h>
@class QYCLA_VoiceRoomBaseModel,YZERoomOrderDemandModel;
NS_ASSUME_NONNULL_BEGIN

@interface XZBossDemandModel : NSObject

@property (copy, nonatomic) NSString *skill_name;
@property (copy, nonatomic) NSString *skill_id;
@property (copy, nonatomic) NSString *max_price;
@property (copy, nonatomic) NSString *min_price;


@property (copy, nonatomic) NSString *skill_accompany_type1;
@property (copy, nonatomic) NSString *skill_unit1;

@property(nonatomic, strong) NSArray *skill_accompany_type;
@property(nonatomic, strong) NSArray *skill_unit;
@end

@interface QYCLA_XZBossDemandView : UIView

@property (strong, nonatomic) QYCLA_VoiceRoomBaseModel *qyParm_roomModel;

@property (strong, nonatomic) YZERoomOrderDemandModel *qyParm_demandModel;

@end

NS_ASSUME_NONNULL_END
