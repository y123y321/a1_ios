
#import <UIKit/UIKit.h>
#import "QYCLA_GradientLabel.h"

@class XZTechnicianUserLevelModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseGradeFoodView : UIView

@property (strong, nonatomic) NSArray *data;
@property (strong, nonatomic) NSArray *taskData;

@property (strong, nonatomic) UIImageView *titleImg;
@property(nonatomic, assign) BOOL isRequest;
@end

@interface XZBaseIMGTITLECell : UICollectionViewCell

@property (strong, nonatomic) UIImageView *titleImg;
@property (strong, nonatomic) UILabel *titleLab;
@property (strong, nonatomic) UILabel *descLab;

@property (strong, nonatomic) XZTechnicianUserLevelModel *model;

@end

NS_ASSUME_NONNULL_END
