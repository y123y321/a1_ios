
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN



typedef NS_ENUM (NSUInteger,GHDropMenuFilterCellType ) {
    


    GHDropMenuFilterCellTypeTag = 1,
    


    GHDropMenuFilterCellTypeInput,
    


    GHDropMenuFilterCellTypeSingleInput,
    


    GHDropMenuFilterCellTypeTagCollection,
    


    GHDropMenuFilterCellTypeTimeChose,
};



typedef NS_ENUM (NSUInteger,GHDropMenuType ) {
    


    GHDropMenuTypeTitle = 1,
    


    GHDropMenuTypeFilter,
    GHDropMenuTypeOptionCollection,
    GHDropMenuTypeWaterFall,
};



@interface GHDropMenuModel : NSObject
@property (nonatomic , strong) NSArray *waterFallTags;



@property (nonatomic , assign) CGFloat menuWidth;



@property (nonatomic , assign) CGFloat sectionCount;
@property (nonatomic , strong) UIColor *titleViewBackGroundColor;



@property (nonatomic , strong) UIColor *optionNormalColor;



@property (nonatomic , strong) UIColor *optionSeletedColor;



@property (nonatomic , strong) UIFont *optionFont;



@property (nonatomic , copy) NSString *titleNormalImageName;



@property (nonatomic , copy) NSString *titleSeletedImageName;



@property (nonatomic , strong) UIColor *titleNormalColor;



@property (nonatomic , strong) UIColor *titleSeletedColor;



@property (nonatomic , assign) BOOL recordSeleted;



@property (nonatomic , assign) GHDropMenuFilterCellType filterCellType;
@property (nonatomic , copy) NSString *singleInput;



@property (nonatomic , copy) NSString *minPrice;



@property (nonatomic , copy) NSString *maxPrice;



@property (nonatomic , assign) BOOL isMultiple;



@property (nonatomic , assign) BOOL cellSeleted;



@property (nonatomic , assign) BOOL sectionSeleted;



@property (nonatomic , assign) BOOL tagSeleted;



@property (nonatomic , assign) BOOL titleSeleted;



@property (nonatomic , strong) NSArray *sections;



@property (nonatomic , assign) NSInteger tagIdentifier;



@property (nonatomic , strong) GHDropMenuModel *dropMenuTagModel;



@property (nonatomic , copy) NSString *sectionHeaderTitle;



@property (nonatomic , copy) NSString *sectionHeaderDetails;



@property (nonatomic , copy) NSString *tagName;



@property (nonatomic , assign) GHDropMenuType dropMenuType;



@property (nonatomic , copy) NSString *title;



@property (nonatomic , copy) NSString *parameter;





@property (nonatomic , assign) NSInteger identifier;
@property (nonatomic , strong) UIFont *titleFont;
@property (nonatomic , assign) CGFloat menuHeight;



@property (nonatomic , strong) NSArray *titles;



@property (nonatomic , strong) NSArray *dataArray;
@property (nonatomic , assign) CGRect frame;



@property (nonatomic , strong) NSIndexPath *indexPath;



@property (nonatomic , copy) NSString *beginTime;



@property (nonatomic , copy) NSString *endTime;




- (NSMutableArray *)creaDropMenuData;
- (NSMutableArray *)creaFilterDropMenuData;
- (NSMutableArray *)creatNormalDropMenuData;
- (NSMutableArray *)creatRandomDropMenuData;

@end

NS_ASSUME_NONNULL_END
