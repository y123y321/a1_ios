//  gitHub:https://github.com/shabake/GHDropMenuDemo

#import <UIKit/UIKit.h>
#import "GHDropMenuHeader.h"

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_GHDropMenu,GHDropMenuModel;
@protocol GHDropMenuDataSource <NSObject>
@required



- (NSArray *)columnTitlesInMeun:(QYCLA_GHDropMenu *)menu;



- (NSArray *)menu:(QYCLA_GHDropMenu *)menu numberOfColumns:(NSInteger)columns;
@end
@protocol GHDropMenuDelegate <NSObject>
@optional



- (void)qyParm_dropMenu: (QYCLA_GHDropMenu *)qyParm_dropMenu
dropMenuModel: (nullable GHDropMenuModel *)qyParm_dropMenuModel
           index: (NSInteger)index;



- (void)qyParm_dropMenu: (QYCLA_GHDropMenu *)qyParm_dropMenu
dropMenuTitleModel: (nullable GHDropMenuModel *)dropMenuTitleModel;




- (void)qyParm_dropMenu: (QYCLA_GHDropMenu *)qyParm_dropMenu
tagArray: (nullable NSArray *)tagArray;

- (void)qyParm_dropMenu: (QYCLA_GHDropMenu *)qyParm_dropMenu
        distance: (CGFloat)distance;
@end

typedef void(^DropMenuTitleBlock)(GHDropMenuModel *qyParm_dropMenuModel);
typedef void(^DropMenuTagArrayBlock)(NSArray *tagArray);
typedef void(^DropMenuFinishBlock)(void);


typedef void(^DropMenuChangeHeightBlock)(void);

@interface QYCLA_GHDropMenu : UIView



+ (instancetype)creatDropMenuWithConfiguration: (nullable GHDropMenuModel *)configuration
                                         frame: (CGRect)frame
                            qyParm_dropMenuTitleBlock: (DropMenuTitleBlock)qyParm_dropMenuTitleBlock
                         qyParm_dropMenuTagArrayBlock: (DropMenuTagArrayBlock)qyParm_dropMenuTagArrayBlock : (DropMenuChangeHeightBlock) changeBlock;




+ (instancetype)creatDropFilterMenuWidthConfiguration: (GHDropMenuModel *)configuration
         qyParm_dropMenuTagArrayBlock: (DropMenuTagArrayBlock)qyParm_dropMenuTagArrayBlock;

@property (nonatomic , strong) NSMutableArray *titles;



@property (nonatomic , strong) GHDropMenuModel *configuration;

@property (nonatomic , strong) UIColor *qyParm_titleViewBackGroundColor;



@property (nonatomic , strong) UIFont *titleFont;



@property (nonatomic , strong) UIColor *qyParm_titleNormalColor;



@property (nonatomic , strong) UIColor *qyParm_titleSeletedColor;



@property (nonatomic , copy) NSString *qyParm_titleNormalImageName;



@property (nonatomic , copy) NSString *qyParm_titleSeletedImageName;



@property (nonatomic , strong) UIFont *qyParm_optionFont;



@property (nonatomic , strong) UIColor *qyParm_optionNormalColor;



@property (nonatomic , strong) UIColor *qyParm_optionSeletedColor;



@property (nonatomic , assign) CGFloat tableY;



@property (nonatomic , assign) CGFloat cellHeight;
@property (nonatomic , weak) id <GHDropMenuDelegate> delegate;
@property (nonatomic , weak) id <GHDropMenuDataSource> dataSource;



@property (nonatomic , assign) NSTimeInterval qyParm_durationTime;



@property (nonatomic , assign) BOOL qyParm_recordSeleted;




@property (nonatomic , assign) NSInteger currentIndex;




- (void)resetMenuStatus;

- (void)show;




- (void)closeMenu;
@end

NS_ASSUME_NONNULL_END
