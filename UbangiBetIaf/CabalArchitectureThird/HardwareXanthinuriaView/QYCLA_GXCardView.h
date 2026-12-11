
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger,GXCardCellSwipeDirection) {
    GXCardCellSwipeDirectionNone = 0,
    GXCardCellSwipeDirectionLeft,
    GXCardCellSwipeDirectionRight,
};

NS_ASSUME_NONNULL_BEGIN

@interface GXCardViewCell : UIView



@property (nonatomic, readonly) IBOutlet UIView *contentView;



@property (nonatomic, copy) NSString *reuseIdentifier;



- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier;



- (void)removeFromSuperviewSwipe:(GXCardCellSwipeDirection)direction;
@end


@class QYCLA_GXCardView;
@protocol GXCardViewDataSource<NSObject>
@required
- (NSInteger)numberOfCountInCardView:(QYCLA_GXCardView *)qyParm_cardView;

- (GXCardViewCell *)qyFunc_cardView:(QYCLA_GXCardView *)cardView cellForRowAtIndex:(NSInteger)index;

@end

@protocol GXCardViewDelegate<NSObject>
@optional

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didRemoveCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index direction:(GXCardCellSwipeDirection)direction qyParm_isGesture:(BOOL)qyParm_isGesture;

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didRemoveLastCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index;

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didRemovePenultimateCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index;

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didDisplayCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index;

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didMoveCell:(GXCardViewCell *)cell forMovePoint:(CGPoint)point direction:(GXCardCellSwipeDirection)direction;

@end

@interface QYCLA_GXCardView : UIView




@property (nonatomic, readonly) NSArray<__kindof GXCardViewCell *> *visibleCells;



@property (nonatomic, readonly) NSInteger qyParm_currentFirstIndex;



@property (nonatomic,   weak) id<GXCardViewDataSource> dataSource;



@property (nonatomic,   weak) id<GXCardViewDelegate> delegate;



@property (nonatomic, assign) NSInteger qyParm_visibleCount;



@property (nonatomic, assign) CGFloat lineSpacing;



@property (nonatomic, assign) CGFloat qyParm_interitemSpacing;



@property (nonatomic, assign) CGFloat maxAngle;

@property (nonatomic, assign) CGFloat maxRemoveDistance;




- (void)reloadData;
- (void)reloadDataAnimated:(BOOL)animated;



- (void)registerNib:(nullable UINib *)qyParm_nib forCellReuseIdentifier:(NSString *)identifier;
- (void)registerClass:(nullable Class)cellClass forCellReuseIdentifier:(NSString *)identifier;



- (__kindof GXCardViewCell *)dequeueReusableCellWithIdentifier:(NSString *)identifier;



- (nullable __kindof GXCardViewCell *)cellForRowAtIndex:(NSInteger)index;



- (NSInteger)indexForCell:(GXCardViewCell *)cell;



- (void)removeTopCardViewFromSwipe:(GXCardCellSwipeDirection)direction;

@end

NS_ASSUME_NONNULL_END
