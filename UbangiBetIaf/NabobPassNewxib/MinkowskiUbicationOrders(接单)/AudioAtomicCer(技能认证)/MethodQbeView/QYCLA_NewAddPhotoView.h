
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewAddPhotoView : UIView

@property (assign, nonatomic) NSInteger maxCount;

@property (strong, nonatomic) NSMutableArray *photos;

@property (strong, nonatomic) NSArray *APhotots;
@property (strong, nonatomic) NSArray *RPhotots;
@property (assign, nonatomic) BOOL isShowDel;
@property (assign, nonatomic) BOOL isFront;
@property (assign, nonatomic) BOOL isAddAllShow;
@property (assign, nonatomic) BOOL isPhotoChange;

@property (copy, nonatomic) void(^deleteAction)(NSInteger index, id model);

@property (copy, nonatomic) void(^showCilkAction)(NSInteger index,UIView *contentView, NSArray *photos);

@property (copy, nonatomic) void(^addAction)();

@end

NS_ASSUME_NONNULL_END
