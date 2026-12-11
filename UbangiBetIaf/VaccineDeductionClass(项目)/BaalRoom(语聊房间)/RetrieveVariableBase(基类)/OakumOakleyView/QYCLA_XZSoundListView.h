
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface XZSoundModel : NSObject

@property (nonatomic, copy) NSString *sound_effect_status;
@property (nonatomic, copy) NSString *sound_effect_name;
@property (nonatomic, copy) NSString *sound_effect_sort;
@property (nonatomic, copy) NSString *sound_effect_update_time;
@property (nonatomic, copy) NSString *sound_effect_source;
@property (nonatomic, copy) NSString *sound_effect_create_time;
@property (nonatomic, copy) NSString *sound_effect_id;
@property (nonatomic, copy) NSString *sound_effect_emoji;

@property (nonatomic, assign) BOOL qyParm_isSeleted;

@end

@interface QYCLA_XZSoundListView : UIView

@property (strong, nonatomic) NSArray<XZSoundModel *> *titles;

@end

NS_ASSUME_NONNULL_END
