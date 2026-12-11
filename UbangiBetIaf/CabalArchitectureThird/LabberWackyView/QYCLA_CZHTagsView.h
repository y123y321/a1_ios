

#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, CZHTagsViewStyle) {
    CZHTagsViewStyleDefault,
    CZHTagsViewStyleFit
    
};

typedef NS_ENUM(NSInteger, CZHTagsViewDisplayMode) {
   CZHTagsViewDisplayModePaddingFirst,
    CZHTagsViewDisplayModeContentFirst
    
};


typedef NS_ENUM(NSInteger, CZHTagsViewSelectMode) {
    CZHTagsViewSelectModeSingle,
    CZHTagsViewSelectModeMulti
    
};


@class QYCLA_CZHTagsView;
@protocol CZHTagsViewDataSource <NSObject>

@optional

- (NSArray *)czh_tagsArrayInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;

@end

@protocol CZHTagsViewDelegate <NSObject>

@optional

- (UIEdgeInsets)czh_insetForTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (CGFloat)czh_marginWithForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (CGFloat)czh_marginHeightForRowInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (CGFloat)czh_heightForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (CGFloat)czh_paddingWidthForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;

- (UIFont *)czh_fontForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;


- (CGFloat)czh_borderWidthForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (CGFloat)czh_cornerRadiusForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;

- (UIColor *)czh_backgroundColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (UIColor *)czh_borderColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (UIColor *)czh_textColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;

- (UIColor *)czh_selectBackgroundColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (UIColor *)czh_selectBorderColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;
- (UIColor *)czh_selectTextColorForItemInTagsView:(QYCLA_CZHTagsView *)qyParm_tagsView;

- (void)czh_tagsView:(QYCLA_CZHTagsView *)qyParm_tagsView didSelectItemWithSelectTagsArray:(NSArray *)qyParm_selectTagsArray;

@end

@interface QYCLA_CZHTagsView : UIView


@property (nonatomic, weak) id<CZHTagsViewDelegate> delegate;
@property (nonatomic, weak) id<CZHTagsViewDataSource> dataSource;


- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style;


- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style qyParm_selectMode:(CZHTagsViewSelectMode)qyParm_selectMode;




- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style qyParm_selectMode:(CZHTagsViewSelectMode)qyParm_selectMode qyParm_displayMode:(CZHTagsViewDisplayMode)qyParm_displayMode;

- (void)reloadData;

@end



