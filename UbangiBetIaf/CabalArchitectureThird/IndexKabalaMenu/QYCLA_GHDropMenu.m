//  gitHub:https://github.com/shabake/GHDropMenuDemo

#import "QYCLA_GHDropMenu.h"
#import "NSArray+NewTT_Bounds.h"
#import "NSString+NewTT_Size.h"
#import "UIView+NewTT_Extension.h"
#import "GHDropMenuModel.h"
#import "QYCLA_GHDropMenuTitleItem.h"
#import "QYCLA_GHDropMenuOptionCell.h"
#import "QYCLA_GHDropMenuFilterSectionHeader.h"
#import "QYCLA_GHDropMenuFilterSingleInputItem.h"
#import "QYCLA_GHDropMenuFilterInputItem.h"
#import "QYCLA_GHDropMenuFilterTagItem.h"
#import "QYCLA_GHDropMenuWaterFallCell.h"
#import "QYCLA_GHDropMenuFilterTimeChoseItem.h"
#import "QYCLA_GHCustomAlertView.h"
#import "QYCLA_GradientButton.h"




typedef NS_ENUM (NSUInteger,GHDropMenuButtonType) {
    


    GHDropMenuButtonTypeSure = 1,
    


    GHDropMenuButtonTypeReset,
};

typedef NS_ENUM (NSUInteger,GHDropMenuShowType) {
    GHDropMenuShowTypeCommon = 1,
    GHDropMenuShowTypeOnlyFilter,
};

@interface QYCLA_GHDropMenu()<UICollectionViewDelegate,UICollectionViewDataSource,UITableViewDataSource,UITableViewDelegate,GHDropMenuFilterTagItemDelegate,GHDropMenuFilterInputItemDelegate,GHDropMenuFilterSingleInputItemDelegate,GHDropMenuTitleItemDelegate,GHDropMenuFilterSectionHeaderDelegate,GHDropMenuFilterTimeChoseItemDelegate>




@property (nonatomic , strong) UICollectionView *collectionView;



@property (nonatomic , strong) UICollectionViewFlowLayout *qyParm_flowLayout;



@property (nonatomic , strong) UITableView *tableView;



@property (nonatomic , strong) NSArray *contents;



@property (nonatomic , assign) CGFloat qyParm_menuHeight;
@property (nonatomic , strong) UIView *qyParm_topLine;
@property (nonatomic , strong) UIView *bottomLine;
@property (nonatomic , strong) UIView *bottomView;




@property (nonatomic , strong) UICollectionView *filter;
@property (nonatomic , strong) UICollectionViewFlowLayout *qyParm_filterFlowLayout;



@property (nonatomic , strong) UIButton *reset;



@property (nonatomic , strong) QYCLA_GradientButton *qyParm_sure;



@property (nonatomic , strong) UIControl *qyParm_filterCover;

@property (nonatomic , strong) NSIndexPath *qyParm_currentIndexPath;

@property (nonatomic , strong) UIControl *qyParm_titleCover;

@property (nonatomic , strong) UIControl *bgCover;

@property (nonatomic , strong) DropMenuChangeHeightBlock changeBlock;

@property (nonatomic , strong) DropMenuTitleBlock qyParm_dropMenuTitleBlock;

@property (nonatomic , strong) DropMenuTagArrayBlock qyParm_dropMenuTagArrayBlock;

@property (nonatomic , assign) GHDropMenuShowType qyParm_dropMenuShowType;



@property (nonatomic , assign) BOOL qyParm_isShow;

@property (nonatomic , assign) CGRect qyParm_sureFrame;
@property (nonatomic , assign) CGRect qyParm_resetFrame;
@end
@implementation QYCLA_GHDropMenu
+ (instancetype)creatDropFilterMenuWidthConfiguration: (GHDropMenuModel *)configuration
                                qyParm_dropMenuTagArrayBlock: (DropMenuTagArrayBlock)qyParm_dropMenuTagArrayBlock {
    QYCLA_GHDropMenu *qyParm_dropMenu = [[QYCLA_GHDropMenu alloc]initWithFrame:CGRectMake(0,0, kGHScreenWidth, kGHScreenHeight)];
    qyParm_dropMenu.qyParm_dropMenuShowType = GHDropMenuShowTypeOnlyFilter;
    qyParm_dropMenu.titles = configuration.titles.mutableCopy;
    qyParm_dropMenu.qyParm_dropMenuTagArrayBlock = qyParm_dropMenuTagArrayBlock;
    [qyParm_dropMenu setupFilterUI];
    return qyParm_dropMenu;
}

+ (instancetype)creatDropMenuWithConfiguration: (GHDropMenuModel *)configuration frame: (CGRect)frame qyParm_dropMenuTitleBlock:(nonnull DropMenuTitleBlock)qyParm_dropMenuTitleBlock qyParm_dropMenuTagArrayBlock:(nonnull DropMenuTagArrayBlock)qyParm_dropMenuTagArrayBlock :(nonnull DropMenuChangeHeightBlock)changeBlock{
    QYCLA_GHDropMenu *qyParm_dropMenu = [[QYCLA_GHDropMenu alloc]initWithFrame:frame];
    qyParm_dropMenu.configuration = configuration;
    qyParm_dropMenu.qyParm_menuHeight = frame.size.height;
    qyParm_dropMenu.tableY = kGHSafeAreaTopHeight + frame.size.height;
    qyParm_dropMenu.qyParm_dropMenuTitleBlock = qyParm_dropMenuTitleBlock;
    qyParm_dropMenu.qyParm_dropMenuTagArrayBlock = qyParm_dropMenuTagArrayBlock;
    qyParm_dropMenu.qyParm_dropMenuShowType = GHDropMenuShowTypeCommon;
    qyParm_dropMenu.changeBlock = changeBlock;
    [qyParm_dropMenu setupUI];
    return qyParm_dropMenu;
}

- (void)setDataSource:(id<GHDropMenuDataSource>)dataSource {
    _dataSource = dataSource;
    
    if (dataSource == nil) {
        return;
    }
    
    NSArray *tempArray = nil;
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(columnTitlesInMeun:)]) {
        tempArray = [self.dataSource columnTitlesInMeun:self];
    }
    NSMutableArray *titles = [NSMutableArray array];
    for (NSInteger index = 0; index < tempArray.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [tempArray by_ObjectAtIndex:index];
        qyParm_dropMenuModel.dropMenuType = GHDropMenuTypeTitle;
        qyParm_dropMenuModel.indexPath = [NSIndexPath indexPathForRow:0 inSection:index];
        qyParm_dropMenuModel.identifier = index;
        [titles addObject:qyParm_dropMenuModel];
    }
    self.titles = titles;
    
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(menu:numberOfColumns:)]) {
        for (NSInteger index = 0; index < titles.count; index++) {
            GHDropMenuModel *dropMenuTitleModel = [titles by_ObjectAtIndex:index];
            NSArray *temp = [self.dataSource menu:self numberOfColumns:index];
            
            NSMutableArray *dataArray = [NSMutableArray array];
            for (NSInteger j = 0; j < temp.count; j++) {
                GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
                qyParm_dropMenuModel.title = [temp by_ObjectAtIndex:j];
                [dataArray addObject: qyParm_dropMenuModel];
            }
            dropMenuTitleModel.dataArray = dataArray;
        }
    }
    [self.collectionView reloadData];
}
- (void)setTitles:(NSMutableArray *)titles {
    _titles = titles;
    [self.tableView reloadData];
    [self.collectionView reloadData];
}
- (void)setTableY:(CGFloat)tableY {
    _tableY = tableY;
    self.tableView.y = tableY;
    self.qyParm_titleCover.y = self.tableView.y;
}
- (void)setCellHeight:(CGFloat)cellHeight {
    _cellHeight = cellHeight;
}
- (void)setQyParm_optionNormalColor:(UIColor *)qyParm_optionNormalColor {
    _qyParm_optionNormalColor = qyParm_optionNormalColor;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        for (GHDropMenuModel *dropMenuOptionModel in dropMenuTitleModel.dataArray) {
            dropMenuOptionModel.optionNormalColor = qyParm_optionNormalColor;
        }
    }
    [self.tableView reloadData];
}
- (void)setQyParm_optionSeletedColor:(UIColor *)qyParm_optionSeletedColor {
    _qyParm_optionSeletedColor = qyParm_optionSeletedColor;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        for (GHDropMenuModel *dropMenuOptionModel  in dropMenuTitleModel.dataArray) {
            dropMenuOptionModel.optionSeletedColor = qyParm_optionSeletedColor;
        }
    }
    [self.tableView reloadData];
}
- (void)setQyParm_optionFont:(UIFont *)qyParm_optionFont {
    _qyParm_optionFont = qyParm_optionFont;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        for (GHDropMenuModel *dropMenuOptionModel  in dropMenuTitleModel.dataArray) {
            dropMenuOptionModel.optionFont = qyParm_optionFont;
        }
    }
    [self.tableView reloadData];
}
- (void)setQyParm_titleNormalImageName:(NSString *)qyParm_titleNormalImageName {
    _qyParm_titleNormalImageName = qyParm_titleNormalImageName;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleNormalImageName = qyParm_titleNormalImageName;
    }
    [self.collectionView reloadData];
}
- (void)setQyParm_titleSeletedImageName:(NSString *)qyParm_titleSeletedImageName {
    _qyParm_titleSeletedImageName = qyParm_titleSeletedImageName;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleSeletedImageName = qyParm_titleSeletedImageName;
    }
    [self.collectionView reloadData];
}
- (void)setQyParm_titleSeletedColor:(UIColor *)qyParm_titleSeletedColor {
    _qyParm_titleSeletedColor = qyParm_titleSeletedColor;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleSeletedColor = qyParm_titleSeletedColor;
    }
    [self.collectionView reloadData];
}
- (void)setQyParm_titleNormalColor:(UIColor *)qyParm_titleNormalColor {
    _qyParm_titleNormalColor = qyParm_titleNormalColor;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleNormalColor = qyParm_titleNormalColor;
    }
    [self.collectionView reloadData];
}
- (void)setTitleFont:(UIFont *)titleFont {
    _titleFont = titleFont;
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleFont = titleFont;
    }
    [self.collectionView reloadData];
}
- (void)setQyParm_titleViewBackGroundColor:(UIColor *)qyParm_titleViewBackGroundColor {
    for (GHDropMenuModel *dropMenuTitleModel in self.titles) {
        dropMenuTitleModel.titleViewBackGroundColor = qyParm_titleViewBackGroundColor;
    }
    [self.collectionView reloadData];
}

- (void)setConfiguration:(GHDropMenuModel *)configuration {
    _configuration = configuration;
    self.titles = configuration.titles.copy;
    [self.tableView reloadData];
    [self.collectionView reloadData];
}

- (instancetype)new {
    @throw [NSException exceptionWithName:NSInternalInconsistencyException reason:@"请使用方法 creatDropMenuWithConfiguration: or creatDropFilterMenuWidthConfiguration: 代替初始化" userInfo:nil];
}
- (instancetype)init {
    @throw [NSException exceptionWithName:NSInternalInconsistencyException reason:@"请使用方法 creatDropMenuWithConfiguration: or creatDropFilterMenuWidthConfiguration: 代替初始化" userInfo:nil];
}
- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self defaultConfiguration];
    }
    return self;
}
- (void)defaultConfiguration {
    self.qyParm_menuHeight = 44;
    self.currentIndex = 0;
    self.cellHeight = 44;
    self.qyParm_isShow = NO;
}

- (void)dismiss {
    
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    self.qyParm_filterCover.backgroundColor = [UIColor clearColor];
    self.qyParm_titleCover.backgroundColor = [UIColor clearColor];
    if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeOptionCollection ) {


        self.qyParm_sure.alpha = 0;
        self.reset.alpha = 0;
    }
    [UIView animateWithDuration:self.qyParm_durationTime animations:^{
        if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeTitle ) {


            self.tableView.frame = CGRectMake(0, self.tableY , kGHScreenWidth, 0);
            self.qyParm_titleCover.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);
        } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeFilter ) {


            self.qyParm_filterCover.frame = CGRectMake(kGHScreenWidth, 0, kGHScreenWidth, kGHScreenHeight);
            
        }  else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeOptionCollection) {
            self.filter.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);
            self.qyParm_titleCover.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);
            self.qyParm_sure.frame = CGRectMake(0, CGRectGetMaxY(self.filter.frame), self.filter.width * 0.5, kFilterButtonHeight);
            self.reset.frame = CGRectMake(self.filter.width * .5, CGRectGetMaxY(self.filter.frame), self.filter.width * 0.5, kFilterButtonHeight);
        }
    } completion:^(BOOL finished) {
        if (self.qyParm_dropMenuShowType == GHDropMenuShowTypeOnlyFilter) {
            [self.layer setOpacity:0.0];
        }
        self.qyParm_isShow = NO;
        [self.tableView reloadData];
        [self.collectionView reloadData];
        self.bgCover.frame = CGRectZero;
        
    }];
}
- (void)show {
    [self.tableView reloadData];
    [self.filter reloadData];
    self.qyParm_sure.alpha = 0;
    self.reset.alpha = 0;
    if (self.qyParm_dropMenuShowType == GHDropMenuShowTypeOnlyFilter) {
        [self.layer setOpacity:1];
    }
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeTitle ) {


        if (!self.qyParm_isShow) {
            self.qyParm_titleCover.backgroundColor = [UIColor clearColor];
        }
        self.filter.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);

    } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeOptionCollection) {
        self.tableView.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);
        [kKeyWindow addSubview:self.filter];
        
        self.filter.frame =  CGRectMake(0, self.tableY, kGHScreenWidth, 0);
        [kKeyWindow addSubview:self.qyParm_sure];
        [kKeyWindow addSubview:self.reset];
        self.reset.frame = CGRectMake(0, CGRectGetMaxY(self.filter.frame), kGHScreenWidth * 0.5, kFilterButtonHeight);
        self.qyParm_sure.frame = CGRectMake(kGHScreenWidth * .5, CGRectGetMaxY(self.filter.frame), kGHScreenWidth * 0.5, kFilterButtonHeight);
        self.qyParm_sure.alpha = 1;
        self.reset.alpha = 1;
        
    } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeFilter) {
        [self dismiss];
        [kKeyWindow addSubview:self.qyParm_filterCover];
        [self.qyParm_filterCover addSubview:self.filter];
        self.filter.frame = CGRectMake(0, 0, kGHScreenWidth, kGHScreenHeight - kFilterButtonHeight - kGHSafeAreaBottomHeight);
        [self.qyParm_filterCover addSubview:self.qyParm_sure];
        [self.qyParm_filterCover addSubview:self.reset];
        self.reset.frame = CGRectMake(self.filter.x, self.filter.frame.size.height, self.filter.width * 0.5, kFilterButtonHeight);
        self.qyParm_sure.frame = CGRectMake(self.filter.frame.size.width * 0.5 +kGHScreenWidth * 0.1 , CGRectGetMaxY(self.filter.frame), self.filter.width * 0.5, kFilterButtonHeight);
        self.qyParm_sure.alpha = 1;
        self.reset.alpha = 1;
    }
    [UIView animateWithDuration:self.qyParm_durationTime animations:^{
        if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeTitle ) {


            self.tableView.frame = CGRectMake(0, self.tableY, kGHScreenWidth, dropMenuTitleModel.dataArray.count * self.cellHeight);
            self.qyParm_titleCover.frame = CGRectMake(0, self.tableY, kGHScreenWidth, kGHScreenHeight - self.qyParm_menuHeight - kGHSafeAreaTopHeight);

            [self.tableView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft | UIRectCornerBottomRight cornerRadius:15];

        } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeFilter ) {


            self.tableView.frame = CGRectMake(0, self.tableY, self.frame.size.width, 0);
            self.qyParm_titleCover.frame = CGRectMake(0, self.tableY, self.frame.size.width, 0);
            self.qyParm_filterCover.frame = CGRectMake(0, 0, kGHScreenWidth, kGHScreenHeight);
        }  else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeOptionCollection ) {


            GHDropMenuModel *qyParm_dropMenu = [self.titles by_ObjectAtIndex:self.currentIndex];
            CGFloat height = qyParm_dropMenu.sections.count * 35;
            for (int index = 0; index < qyParm_dropMenu.sections.count; index++) {
                GHDropMenuModel *qyParm_dropMenuModel = [qyParm_dropMenu.sections by_ObjectAtIndex: index];
                float h = qyParm_dropMenuModel.dataArray.count/4.0;
                if (h>(int)h) {
                    height += ((int)h+1) *32;
                }else{
                    height += h *32;
                }
            }
            self.filter.frame =  CGRectMake(0, self.tableY, kGHScreenWidth, height + self.qyParm_menuHeight + kScaleWidth(32 + 39) + kFilterButtonHeight/2);
            self.qyParm_titleCover.frame = CGRectMake(0, self.tableY, kGHScreenWidth, kGHScreenHeight - self.qyParm_menuHeight - kGHSafeAreaTopHeight);

            CGRect frame1 = self.qyParm_sureFrame;
            frame1.origin.y = CGRectGetMaxY(self.filter.frame) - kScaleWidth(16 +35);
            CGRect frame2 = self.qyParm_resetFrame;
            frame2.origin.y = frame1.origin.y;
            self.reset.frame = frame1;
            self.qyParm_sure.frame = frame2;
            [self.filter qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft | UIRectCornerBottomRight cornerRadius:15];
        }
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.1 animations:^{
            if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeFilter ) {


                self.qyParm_filterCover.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:102.0/255];
            } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeTitle) {
                self.qyParm_titleCover.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:102.0/255];
            } else if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeOptionCollection) {
                self.qyParm_titleCover.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:102.0/255];
            }
        } completion:^(BOOL finished) {
            self.bgCover.frame = [UIScreen mainScreen].bounds;
            self.qyParm_isShow = YES;
        }];
    }];
}
- (void)layoutSubviews {
    [super layoutSubviews];
    self.collectionView.frame = CGRectMake(0, 0, self.width, self.height);
    self.bottomLine.frame = CGRectMake(0, self.qyParm_menuHeight - 1, kGHScreenWidth, 0);
    self.tableView.frame = CGRectMake(0, self.tableY, kGHScreenWidth, 0);
}
- (void)setupUI {
    [kKeyWindow addSubview:self.bgCover];
    [self addSubview:self.collectionView];
    [kKeyWindow addSubview:self.qyParm_filterCover];
    [kKeyWindow addSubview:self.qyParm_titleCover];
    [self.qyParm_titleCover addSubview:self.qyParm_sure];
    [self.qyParm_titleCover addSubview:self.reset];
    [self.qyParm_filterCover addSubview:self.filter];
    [self.qyParm_filterCover addSubview:self.bottomView];
    [self.qyParm_filterCover addSubview:self.qyParm_sure];
    [self.qyParm_filterCover addSubview:self.reset];
    [self.collectionView addSubview:self.bottomLine];
    [kKeyWindow addSubview:self.tableView];

}

- (void)setupFilterUI {
    [kKeyWindow addSubview:self];
    [self addSubview:self.qyParm_filterCover];
    [self.qyParm_filterCover addSubview:self.filter];
    [self.qyParm_filterCover addSubview:self.bottomView];
    [self.qyParm_filterCover addSubview:self.qyParm_sure];
    [self.qyParm_filterCover addSubview:self.reset];
}
- (void)closeMenu {
    [self.bgCover removeFromSuperview];
    [self.tableView removeFromSuperview];
    [self.qyParm_titleCover removeFromSuperview];
    [self.filter removeFromSuperview];
    [self.qyParm_filterCover removeFromSuperview];
    [self.qyParm_sure removeFromSuperview];
    [self.reset removeFromSuperview];
    [self.collectionView removeFromSuperview];
}



- (void)resetMenuStatus {
    for (GHDropMenuModel *qyParm_dropMenuModel in self.titles) {
        qyParm_dropMenuModel.titleSeleted = NO;
    }
    [self.filter reloadData];
    [self.collectionView reloadData];
    [self dismiss];
}
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self resetMenuStatus];
}


- (void)dropMenuFilterSingleInputItem:(QYCLA_GHDropMenuFilterSingleInputItem *)item
                        qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    GHDropMenuModel *dropMenuSectionModel = [dropMenuTitleModel.sections by_ObjectAtIndex: qyParm_dropMenuModel.indexPath.section];
    GHDropMenuModel *dropMenuTagModel = [dropMenuSectionModel.dataArray by_ObjectAtIndex:qyParm_dropMenuModel.indexPath.row];
    dropMenuTagModel.singleInput = qyParm_dropMenuModel.singleInput;
}

- (void)dropMenuFilterEndInputItem:(QYCLA_GHDropMenuFilterInputItem *)item qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    if (qyParm_dropMenuModel.minPrice.length && qyParm_dropMenuModel.maxPrice.length) {
        if (qyParm_dropMenuModel.minPrice.doubleValue > qyParm_dropMenuModel.maxPrice.doubleValue) {
            UIAlertView *alert = [[UIAlertView alloc]initWithTitle:@"提示" message:@"最小价格不能大于最大价格,请重新选择" delegate:nil cancelButtonTitle:@"我知道了" otherButtonTitles:nil, nil];
            [alert show];
            qyParm_dropMenuModel.minPrice = @"";

            qyParm_dropMenuModel.maxPrice = @"";

            [self.filter reloadData];
        }
    }
}

- (void)dropMenuFilterTimeChoseItem:(QYCLA_GHDropMenuFilterTimeChoseItem *)item type:(GHDropMenuFilterTimeChoseItemType)type qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    QYCLA_GHCustomAlertView *alert = [[QYCLA_GHCustomAlertView alloc]init];
    alert.qyParm_alertHeight = 220;
    alert.qyParm_alertTitle = type == GHDropMenuFilterTimeChoseItemTypeBeginTime ?@"选择开始时间":@"选择结束时间";
    alert.qyParm_positionType = GHCustomAlertViewPositionType_bottom;
    alert.qyParm_timeBlock = ^(NSString *time) {
        if (type == GHDropMenuFilterTimeChoseItemTypeBeginTime) {
            qyParm_dropMenuModel.beginTime = time;
        } else {
            qyParm_dropMenuModel.endTime = time;
        }
    };
    alert.qyParm_dimissFinish = ^{
        [self.filter reloadData];
    };
    [alert show];
}

- (void)dropMenuFilterInputItem:(QYCLA_GHDropMenuFilterInputItem *)item
                  qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    GHDropMenuModel *dropMenuSectionModel = [dropMenuTitleModel.sections by_ObjectAtIndex: qyParm_dropMenuModel.indexPath.section];
    GHDropMenuModel *dropMenuTagModel = [dropMenuSectionModel.dataArray by_ObjectAtIndex:qyParm_dropMenuModel.indexPath.row];
    dropMenuTagModel.minPrice = qyParm_dropMenuModel.minPrice;
    dropMenuTagModel.maxPrice = qyParm_dropMenuModel.maxPrice;
}

- (void)dropMenuFilterSectionHeader:(QYCLA_GHDropMenuFilterSectionHeader *)header
                      qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    qyParm_dropMenuModel.sectionSeleted = !qyParm_dropMenuModel.sectionSeleted;
    [self.filter reloadData];
}

- (void)dropMenuFilterTagItem:(QYCLA_GHDropMenuFilterTagItem *)item
                qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    GHDropMenuModel *dropMenuSectionModel = [dropMenuTitleModel.sections by_ObjectAtIndex: qyParm_dropMenuModel.indexPath.section];
    


    [self actionMultipleWithDropMenuModel:qyParm_dropMenuModel dropMenuSectionModel:dropMenuSectionModel];
    


    [self actionSectionHeaderDetailsWithDropMenuModel:qyParm_dropMenuModel dropMenuSectionModel:dropMenuSectionModel];
    [self.filter reloadData];
}

- (void)actionSectionHeaderDetailsWithDropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel
                               dropMenuSectionModel: (GHDropMenuModel *)dropMenuSectionModel {
    
    NSMutableString *qyParm_details = [NSMutableString string];
    for (GHDropMenuModel *dropMenuTagModel in dropMenuSectionModel.dataArray) {
        if (dropMenuTagModel.tagSeleted) {
            [qyParm_details appendFormat:@"%@,", dropMenuTagModel.tagName];
        }
    }
    if (qyParm_details.length) {
        [qyParm_details deleteCharactersInRange:NSMakeRange(qyParm_details.length - 1, 1)];
    }
    dropMenuSectionModel.sectionHeaderDetails = qyParm_details;
}
- (void)actionMultipleWithDropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel
                   dropMenuSectionModel: (GHDropMenuModel *)dropMenuSectionModel {
    
    


    NSString *currentSeletedStr = [NSString string];
    if (dropMenuSectionModel.isMultiple) {
        
    } else {
        for (GHDropMenuModel *dropMenuTagModel in dropMenuSectionModel.dataArray) {
            if (dropMenuTagModel.tagSeleted) {
                currentSeletedStr = dropMenuTagModel.tagName;
            }
            dropMenuTagModel.tagSeleted = NO;
        }
    }
    if (self.qyParm_currentIndexPath != qyParm_dropMenuModel.indexPath ) {


        if ([currentSeletedStr isEqualToString:qyParm_dropMenuModel.tagName]) {
            qyParm_dropMenuModel.tagSeleted = NO;
        } else {
            qyParm_dropMenuModel.tagSeleted = !qyParm_dropMenuModel.tagSeleted ;
        }
        self.qyParm_currentIndexPath = qyParm_dropMenuModel.indexPath;
    } else {
        if ([currentSeletedStr isEqualToString:qyParm_dropMenuModel.tagName]) {
            if (dropMenuSectionModel.isMultiple) {
                qyParm_dropMenuModel.tagSeleted = YES;
            } else {
                qyParm_dropMenuModel.tagSeleted = NO;
            }
        } else {
            qyParm_dropMenuModel.tagSeleted = !qyParm_dropMenuModel.tagSeleted ;
        }
        self.qyParm_currentIndexPath = nil;
    }
}

- (void)dropMenuTitleItem: (QYCLA_GHDropMenuTitleItem *)item
            qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel {
    
    qyParm_dropMenuModel.titleSeleted = !qyParm_dropMenuModel.titleSeleted;
    self.currentIndex = qyParm_dropMenuModel.indexPath.row;
    
    if (qyParm_dropMenuModel.titleSeleted) {
        self.contents = qyParm_dropMenuModel.dataArray.copy;
        for (GHDropMenuModel *model in self.titles) {
            if (model.identifier != qyParm_dropMenuModel.identifier) {
                model.titleSeleted = NO;
            }
        }
        if (self.changeBlock) {
            self.changeBlock();
        }
        [self show];
    } else {
        [self dismiss];
    }
    
    [self.collectionView reloadData];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    
    if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeWaterFall) {
        QYCLA_GHDropMenuWaterFallCell *cell = (QYCLA_GHDropMenuWaterFallCell *)[tableView.dataSource tableView:self.tableView cellForRowAtIndexPath:indexPath];
        return [cell getCellHeight];
    } else {
        return self.cellHeight;
    }
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.contents.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    
    GHDropMenuModel *qyParm_dropMenuModel = [dropMenuTitleModel.dataArray by_ObjectAtIndex: indexPath.row];
    qyParm_dropMenuModel.indexPath = [NSIndexPath indexPathForRow:indexPath.row inSection:dropMenuTitleModel.indexPath.row];
    
    if (dropMenuTitleModel.dropMenuType == GHDropMenuTypeWaterFall) {
        QYCLA_GHDropMenuWaterFallCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("GHDropMenuWaterFallCellID")];

        cell.qyParm_tags = qyParm_dropMenuModel.waterFallTags;
        return cell;
    } else {
        NSString *cellIdentifier = [NSString stringWithFormat:kHMD("GHDropMenuOptionCellID%ld%ld%ld"),indexPath.section,indexPath.row,(long)dropMenuTitleModel.identifier];

        
        QYCLA_GHDropMenuOptionCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
        if (cell == nil) {
            cell = [[QYCLA_GHDropMenuOptionCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellIdentifier];
        }
        cell.qyParm_dropMenuModel = qyParm_dropMenuModel;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        return cell;
    }
    return [UITableViewCell new];

}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    GHDropMenuModel *qyParm_dropMenuModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    for (GHDropMenuModel *dropMenuContentModel in qyParm_dropMenuModel.dataArray) {
        dropMenuContentModel.cellSeleted = NO;
    }
    GHDropMenuModel *contentModel = [qyParm_dropMenuModel.dataArray by_ObjectAtIndex:indexPath.row];
    if (self.configuration.recordSeleted) {
        qyParm_dropMenuModel.title = contentModel.title;
    }
    
    contentModel.cellSeleted = !contentModel.cellSeleted;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_dropMenu:dropMenuTitleModel:)]) {
        [self.delegate qyParm_dropMenu:self dropMenuTitleModel:contentModel];
    }
    
    if (self.qyParm_dropMenuTitleBlock) {
        self.qyParm_dropMenuTitleBlock(contentModel);
    }
    
    [self resetMenuStatus];
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForFooterInSection:(NSInteger)section  {
    if (self.filter == collectionView) {
        return CGSizeMake(kGHScreenWidth * 0.8, 10);
    } else {
        return CGSizeZero;
    }
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section {
    if (self.filter == collectionView) {
        return CGSizeMake(kGHScreenWidth * 0.8, 44);
    } else {
        return CGSizeZero;
    }
}
- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView
           viewForSupplementaryElementOfKind:(NSString *)kind
                                 atIndexPath:(NSIndexPath *)indexPath {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    GHDropMenuModel *dropMenuSectionModel = [dropMenuTitleModel.sections by_ObjectAtIndex:indexPath.section];
    dropMenuSectionModel.indexPath = indexPath;
    if ([kind isEqualToString:UICollectionElementKindSectionHeader] && self.filter == collectionView) {
        QYCLA_GHDropMenuFilterSectionHeader *header  = [collectionView dequeueReusableSupplementaryViewOfKind:kind withReuseIdentifier:kHMD("GHDropMenuFilterSectionHeaderID") forIndexPath:indexPath];

        header.qyParm_dropMenuModel = dropMenuSectionModel;
        header.delegate = self;
        return header;
    } else if ([kind isEqualToString:UICollectionElementKindSectionFooter] && self.filter == collectionView) {
        return [collectionView dequeueReusableSupplementaryViewOfKind:kind withReuseIdentifier:kHMD("UICollectionReusableViewID") forIndexPath:indexPath];

    } else {
        return [UICollectionReusableView new];
    }
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    GHDropMenuModel *qyParm_dropMenuModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    
    if (collectionView == self.collectionView) {
        return CGSizeMake(self.frame.size.width /self.titles.count, self.qyParm_menuHeight - 0.01f);
    } else if (collectionView == self.filter) {
        GHDropMenuModel *dropMenuSectionModel = [qyParm_dropMenuModel.sections by_ObjectAtIndex:indexPath.section];
        if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTag) {
            return CGSizeMake((qyParm_dropMenuModel.menuWidth - (qyParm_dropMenuModel.sectionCount + 1) * 0.1) /qyParm_dropMenuModel.sectionCount , 32.01f);
        } else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeInput ||
                   dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeSingleInput ||
                   dropMenuSectionModel.filterCellType ==GHDropMenuFilterCellTypeTimeChose) {
            return CGSizeMake(qyParm_dropMenuModel.menuWidth - (qyParm_dropMenuModel.sectionCount -1) * 10,32.01f);
        } else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTagCollection) {
            return CGSizeMake((qyParm_dropMenuModel.menuWidth - (qyParm_dropMenuModel.sectionCount + 1) * 10) / (qyParm_dropMenuModel.sectionCount + 1), 32.01f);
        } else {
            return CGSizeZero;
        }
    } else {
        return CGSizeZero;
    }
}
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex: self.currentIndex];
    if (self.filter == collectionView) {
        return dropMenuTitleModel.sections.count;
    } else if (collectionView == self.collectionView){
        
        return 1;
    } else {
        
        return 0;
    }
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (self.collectionView == collectionView) {
        return self.titles.count;
    } else if (self.filter == collectionView) {
        GHDropMenuModel *qyParm_dropMenuModel = [self.titles by_ObjectAtIndex: self.currentIndex];
        GHDropMenuModel *dropMenuSectionModel = [qyParm_dropMenuModel.sections by_ObjectAtIndex: section];
        if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTag) {
            return dropMenuSectionModel.sectionSeleted ? dropMenuSectionModel.dataArray.count:dropMenuSectionModel.dataArray.count > 4 ? 4:dropMenuSectionModel.dataArray.count;
        } else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeInput ||
                   dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeSingleInput) {
            return 1;
        } else {
            return dropMenuSectionModel.dataArray.count;
        }
    } else {
        return 0;
    }
}
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (collectionView == self.collectionView) {
        NSString *identifier = [NSString stringWithFormat:kHMD("GHDropMenuTitleItemID%ld%ld"),(long)indexPath.section,(long)indexPath.row];

        [collectionView registerClass:[QYCLA_GHDropMenuTitleItem class] forCellWithReuseIdentifier:identifier];
        GHDropMenuModel *qyParm_dropMenuModel = [self.titles by_ObjectAtIndex:indexPath.row];
        qyParm_dropMenuModel.indexPath = indexPath;
        QYCLA_GHDropMenuTitleItem *cell = [collectionView dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
        cell.qyParm_dropMenuModel = qyParm_dropMenuModel;
        cell.delegate = self;
        return cell;
    } else if (collectionView == self.filter) {
        NSString *identifier = [NSString stringWithFormat:kHMD("GHDropMenuFilterTagItemID%ld%ld"),(long)indexPath.section,(long)indexPath.row];

        [self.filter registerClass:[QYCLA_GHDropMenuFilterTagItem class] forCellWithReuseIdentifier:identifier];
        
        GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex: self.currentIndex];
        GHDropMenuModel *dropMenuSectionModel = [dropMenuTitleModel.sections by_ObjectAtIndex: indexPath.section];
        GHDropMenuModel *dropMenuTagModel = [dropMenuSectionModel.dataArray by_ObjectAtIndex: indexPath.row];
        dropMenuTagModel.indexPath = indexPath;
        if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTag) {
            QYCLA_GHDropMenuFilterTagItem *cell = [collectionView dequeueReusableCellWithReuseIdentifier:identifier forIndexPath:indexPath];
            cell.qyParm_dropMenuModel = dropMenuTagModel;
            cell.delegate = self;
            return cell;
        } else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeInput) {
            QYCLA_GHDropMenuFilterInputItem *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("GHDropMenuFilterInputItemID") forIndexPath:indexPath];

            cell.qyParm_dropMenuModel = dropMenuTagModel;
            cell.delegate = self;
            return cell;
        } else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeSingleInput) {
            QYCLA_GHDropMenuFilterSingleInputItem *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("GHDropMenuFilterSingleInputItemID") forIndexPath:indexPath];

            cell.qyParm_dropMenuModel = dropMenuTagModel;
            cell.delegate = self;
            return cell;
        }  else if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTimeChose) {
            QYCLA_GHDropMenuFilterTimeChoseItem *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("GHDropMenuFilterTimeChoseItemID") forIndexPath:indexPath];

            cell.qyParm_dropMenuModel = dropMenuTagModel;
            cell.delegate = self;
            return cell;
        } else  {
            return [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("UICollectionViewCellID") forIndexPath:indexPath];

        }
    } else {
        return [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("UICollectionViewCellID") forIndexPath:indexPath];

    }
}

- (void)tap:(UITapGestureRecognizer *)gesture {
    [self resetMenuStatus];
}

- (void)clickButton: (UIButton *)button {
    GHDropMenuModel *dropMenuTitleModel = [self.titles by_ObjectAtIndex:self.currentIndex];
    if (button.tag == GHDropMenuButtonTypeSure) {
        NSMutableArray *dataArray = [NSMutableArray array];
        for (GHDropMenuModel *dropMenuSectionModel in dropMenuTitleModel.sections) {
            for (GHDropMenuModel *dropMenuTagModel in dropMenuSectionModel.dataArray) {
                if (dropMenuTagModel.tagSeleted) {
                    [dataArray addObject:dropMenuTagModel];
                }
                if (dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeInput ||
                    dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeSingleInput ||
                    dropMenuSectionModel.filterCellType == GHDropMenuFilterCellTypeTimeChose) {
                    
                    [dataArray addObject:dropMenuTagModel];
                }
            }
        }
        [self resetMenuStatus];
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_dropMenu:tagArray:)]) {
            [self.delegate qyParm_dropMenu:self tagArray:dataArray.copy];
        }
        if (self.qyParm_dropMenuTagArrayBlock) {
            self.qyParm_dropMenuTagArrayBlock(dataArray.copy);
        }
    } else if (button.tag == GHDropMenuButtonTypeReset){
        for (GHDropMenuModel *dropMenuSectionModel in dropMenuTitleModel.sections) {
            dropMenuSectionModel.sectionHeaderDetails = @"";

            for (GHDropMenuModel *dropMenuTagModel in dropMenuSectionModel.dataArray) {
                dropMenuTagModel.tagSeleted = NO;
                dropMenuTagModel.minPrice = @"";

                dropMenuTagModel.maxPrice = @"";

            }
        }
        [self.filter reloadData];
    }
}
- (void)clickControl {
    [self resetMenuStatus];
}
- (UIView *)bottomView {
    if (_bottomView == nil) {
        _bottomView = [[UIView alloc]init];
        _bottomView.backgroundColor = [UIColor whiteColor];
        _bottomView.frame = CGRectMake(self.filter.frame.origin.x, self.filter.frame.size.height + self.filter.frame.origin.y + kFilterButtonHeight,self.filter.frame.size.width , kGHSafeAreaBottomHeight);
    }
    return _bottomView;
}
- (UIControl *)qyParm_titleCover {
    if (_qyParm_titleCover == nil) {
        _qyParm_titleCover = [[UIControl alloc]init];
        _qyParm_titleCover.frame = CGRectMake(0, self.frame.size.height + kGHSafeAreaTopHeight, kGHScreenWidth, 0);
        [_qyParm_titleCover addTarget:self action:@selector(clickControl) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_titleCover.backgroundColor = [UIColor clearColor];
    }
    return _qyParm_titleCover;
}
- (UIControl *)qyParm_filterCover {
    if (_qyParm_filterCover == nil) {
        _qyParm_filterCover = [[UIControl alloc]init];
        _qyParm_filterCover.frame = CGRectMake(kGHScreenWidth, 0, kGHScreenWidth, kGHScreenHeight);
        [_qyParm_filterCover addTarget:self action:@selector(clickControl) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_filterCover.backgroundColor = [UIColor clearColor];
    }
    return _qyParm_filterCover;
}

- (UIControl *)bgCover{
    if (_bgCover == nil) {
        _bgCover = [[UIControl alloc]init];
        _bgCover.frame = CGRectZero;;
        [_bgCover addTarget:self action:@selector(clickControl5) forControlEvents:UIControlEventTouchUpInside];
    }
    return _bgCover;
}
- (void)clickControl5 {
    [self resetMenuStatus];
}

- (UIButton *)reset {
    if (_reset == nil) {
        self.qyParm_resetFrame = CGRectMake(kScaleWidth(24 + 100 + 17), self.filter.frame.size.height, kScaleWidth(210), 40);
        _reset = [[UIButton alloc]init];
        _reset.frame = self.qyParm_resetFrame;
        _reset.backgroundColor = [UIColor whiteColor];
        [_reset.titleLabel setFont:kGlobelMediumFont(14)];
        [_reset setTitle:@"重置" forState:UIControlStateNormal];
        [_reset setTitleColor:kThemeColor forState:UIControlStateNormal];
        [_reset addTarget:self action:@selector(clickButton:) forControlEvents:UIControlEventTouchUpInside];
        _reset.tag = GHDropMenuButtonTypeReset;
        _reset.layer.cornerRadius = 20;
        _reset.layer.borderColor = kThemeColor.CGColor;
        _reset.layer.borderWidth = 1;

        
        UIView *line = [[UIView alloc]init];
        line.backgroundColor = kLineColor;
        line.alpha = .1;
        line.frame = CGRectMake(0, 0, _reset.frame.size.width, 1);
        [_reset addSubview:line];
        _reset.alpha = 0;
    }
    return _reset;
}
- (QYCLA_GradientButton *)qyParm_sure {
    if (_qyParm_sure == nil) {
        self.qyParm_sureFrame = CGRectMake(kScaleWidth(24), self.filter.frame.size.height, kScaleWidth(100), 40);
        _qyParm_sure = [[QYCLA_GradientButton alloc]init];
        _qyParm_sure.frame = self.qyParm_sureFrame;
        _qyParm_sure.backgroundColor = kThemeColor;
        _qyParm_sure.layer.cornerRadius = 20;
        _qyParm_sure.layer.masksToBounds = true;
        [_qyParm_sure.titleLabel setFont:kGlobelMediumFont(14)];
        [_qyParm_sure setTitle:@"确认" forState:UIControlStateNormal];
        [_qyParm_sure setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _qyParm_sure.tag = GHDropMenuButtonTypeSure;
        [_qyParm_sure addTarget:self action:@selector(clickButton:) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_sure.alpha = 0;
        _qyParm_sure.qyParm_gradientType = YZEGradientTypeLeftToRight;
        _qyParm_sure.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
        
    }
    return _qyParm_sure;
}
- (UITableView *)tableView {
    if (_tableView == nil) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectMake(0, self.tableY, 0, 0) style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.bounces = NO;
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [_tableView registerClass:[QYCLA_GHDropMenuOptionCell class] forCellReuseIdentifier:kHMD("GHDropMenuOptionCellID")];

        [_tableView registerClass:[QYCLA_GHDropMenuWaterFallCell class] forCellReuseIdentifier:kHMD("GHDropMenuWaterFallCellID")];

        [_tableView addSubview:self.qyParm_topLine];
        _tableView.scrollEnabled = false;
        self.qyParm_topLine.frame = CGRectMake(20, 0, kGHScreenWidth-40, 0);

    }
    return _tableView;
}
- (UICollectionViewFlowLayout *)qyParm_filterFlowLayout {
    if (_qyParm_filterFlowLayout == nil) {
        _qyParm_filterFlowLayout = [[UICollectionViewFlowLayout alloc]init];
        _qyParm_filterFlowLayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        _qyParm_filterFlowLayout.minimumLineSpacing = 10.01f;
        _qyParm_filterFlowLayout.minimumInteritemSpacing = 0;
    }
    return _qyParm_filterFlowLayout;
}
- (UICollectionViewFlowLayout *)qyParm_flowLayout {
    if (_qyParm_flowLayout == nil) {
        _qyParm_flowLayout = [[UICollectionViewFlowLayout alloc]init];
        _qyParm_flowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        _qyParm_flowLayout.minimumLineSpacing = 0.01f;
        _qyParm_flowLayout.minimumInteritemSpacing = 0.01f;
    }
    return _qyParm_flowLayout;
}
- (UICollectionView *)filter {
    if (_filter == nil) {
        _filter = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kGHScreenWidth , kGHScreenHeight - kFilterButtonHeight - kGHSafeAreaBottomHeight) collectionViewLayout:self.qyParm_filterFlowLayout];
        _filter.delegate = self;
        _filter.dataSource = self;
        _filter.backgroundColor = [UIColor whiteColor];
        [_filter registerClass:[QYCLA_GHDropMenuFilterTagItem class] forCellWithReuseIdentifier:kHMD("GHDropMenuFilterTagItemID")];

        [_filter registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("UICollectionViewCellID")];

        [_filter registerClass:[QYCLA_GHDropMenuFilterSectionHeader class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("GHDropMenuFilterSectionHeaderID")];

        [_filter registerClass:[QYCLA_GHDropMenuFilterInputItem class] forCellWithReuseIdentifier:kHMD("GHDropMenuFilterInputItemID")];

        [_filter registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:kHMD("UICollectionReusableViewID")];

        [_filter registerClass:[QYCLA_GHDropMenuFilterSingleInputItem class] forCellWithReuseIdentifier:kHMD("GHDropMenuFilterSingleInputItemID")];

        [_filter registerClass:[QYCLA_GHDropMenuFilterTimeChoseItem class] forCellWithReuseIdentifier:kHMD("GHDropMenuFilterTimeChoseItemID")];

    }
    return _filter;
}

- (UICollectionView *)collectionView {
    if (_collectionView == nil) {
        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectMake(kGHScreenWidth, 0, kGHScreenWidth, self.qyParm_menuHeight) collectionViewLayout:self.qyParm_flowLayout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.backgroundColor = [UIColor whiteColor];
        _collectionView.layer.borderColor = [UIColor clearColor].CGColor;
        [_collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("UICollectionViewCellID")];

        [_collectionView registerClass:[QYCLA_GHDropMenuTitleItem class] forCellWithReuseIdentifier:kHMD("GHDropMenuTitleItemID")];

        _collectionView.showsHorizontalScrollIndicator = false;
    }
    return _collectionView;
}


- (UIView *)bottomLine {
    if (_bottomLine == nil) {
        _bottomLine = [[UIView alloc]init];
        _bottomLine.backgroundColor = [UIColor darkGrayColor];
        _bottomLine.alpha = 0;
    }
    return _bottomLine;
}
- (UIView *)qyParm_topLine {
    if (_qyParm_topLine == nil) {
        _qyParm_topLine = [[UIView alloc]init];
        _qyParm_topLine.backgroundColor = [UIColor darkGrayColor];
        _qyParm_topLine.alpha = .1;
    }
    return _qyParm_topLine;
}

- (void)dealloc {
    kLog(@"释放了");
}
@end
