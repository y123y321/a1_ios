
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AllSkillVC : UIViewController
@property (copy, nonatomic) NSString *qyParm_isCer;

@property (copy, nonatomic) NSString *haveUrl;

@property (assign, nonatomic) BOOL qyParm_isFullScreen;

@property (nonatomic, copy) NSString *titleName;

@property (strong, nonatomic) UICollectionView *collectionView;

@property(nonatomic, copy) void (^backData)(NSDictionary *data);

@property(nonatomic, copy) void (^clickCellBlock)(NSString *skillID);

@end

NS_ASSUME_NONNULL_END
