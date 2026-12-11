
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZHeatDefaultCell : UITableViewCell

@property(nonatomic, assign) BOOL isLive;
@property (strong, nonatomic) id model;

@property (strong, nonatomic) id qyParm_hourModel;

@property (assign, nonatomic) NSInteger index;

@property (copy, nonatomic) NSString *roomId;

@end

NS_ASSUME_NONNULL_END
