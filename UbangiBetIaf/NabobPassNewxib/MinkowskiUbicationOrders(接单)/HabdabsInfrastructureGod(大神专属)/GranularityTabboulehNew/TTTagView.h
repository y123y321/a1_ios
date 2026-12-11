
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TTTagItem : UIButton

@property (strong, nonatomic) UIColor *ffPF_normalBackgroundColor;

@property (strong, nonatomic) UIColor *selectedBackgroundColor;

@property (strong, nonatomic) UIColor *ffPF_normalBorderColor;

@property (strong, nonatomic) UIColor *selectedBorderColor;

@property(nonatomic,strong) id model;

@end


@interface TTTagView : UIView






@property (nonatomic,retain) NSArray *ffPF_tagsArray;




@property (nonatomic,retain) NSArray *ffPF_defaultSelectTags;




@property (nonatomic,strong) NSArray *ffPF_selectTags;

@property (nonatomic) NSInteger numberOfLines;
@property (nonatomic) CGFloat lineSpacing;
@property (nonatomic) CGFloat ffPF_itemSpacing;

@property(nonatomic,assign) CGFloat cornerRadius;

@property (strong, nonatomic) UIColor *ffPF_tagTextColor;
@property (strong, nonatomic) UIColor *ffPF_tagSelectedTextColor;
@property (strong, nonatomic) UIColor *ffPF_tagBackgroundColor;
@property (strong, nonatomic) UIColor *ffPF_tagSelectedBackgroundColor;
@property (strong, nonatomic) UIColor *ffPF_tagBorderColor;
@property (strong, nonatomic) UIColor *ffPF_tagSelectedBorderColor;
@property (strong, nonatomic) UIFont *ffPF_tagFont;
@property (strong, nonatomic) UIFont *ffPF_tagSelectedFont;
@property (strong, nonatomic) UIImage *ffPF_pageIndicatorImage;
@property (strong, nonatomic) UIImage *ffPF_currentPageIndicatorImage;
@property (strong, nonatomic) UIColor *pageIndicatorTintColor;
@property (strong, nonatomic) UIColor *currentPageIndicatorTintColor;

@property (copy, nonatomic) void(^ffPF_cilkAction)(NSString *text);

@property(nonatomic,assign) CGSize contentSize;

@property(nonatomic,strong) UIScrollView *scrollView;

@property (nonatomic) BOOL selected;
@property (nonatomic) BOOL allowsSelection;
@property (nonatomic) BOOL allowsMultipleSelection;

@property (nonatomic) BOOL ffPF_pageControlEnabled;
@property (nonatomic) BOOL ffPF_isCilk;

- (void)FFPf_addTag:(id)model;
- (void)FFPf_removeTag:(id)model;

@end

NS_ASSUME_NONNULL_END
