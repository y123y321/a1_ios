//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDLiveInfoPopView : UIView

@property (weak, nonatomic) IBOutlet UIImageView *imageUser;

@property (weak, nonatomic) IBOutlet UILabel *labelName;


@property (nonatomic, copy) NSString *userId;
@property (nonatomic, copy) NSString *room_id;

@end

NS_ASSUME_NONNULL_END
