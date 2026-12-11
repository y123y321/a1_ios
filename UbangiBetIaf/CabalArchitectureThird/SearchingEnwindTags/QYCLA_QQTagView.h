
#import <UIKit/UIKit.h>
#import "QYCLA_QQTagItem.h"

@class QYCLA_QQTagView,QYCLA_QQTagItem;
@protocol QQTagViewDelegate <NSObject>


- (void)QYCLA_QQTagView:(QYCLA_QQTagView *)QYCLA_QQTagView sizeChange:(CGRect)newSize;
- (void)QYCLA_QQTagView:(QYCLA_QQTagView *)QYCLA_QQTagView QYCLA_QQTagItem:(QYCLA_QQTagItem *)QYCLA_QQTagItem;

@end

@interface QYCLA_QQTagView : UIView <QQTagItemDelegate>
@property (nonatomic,weak) id<QQTagViewDelegate> delegate;

@property (nonatomic,assign) QQTagStyle qyParm_Style;
@property(nonatomic, assign) CGFloat qyParm_tagSpace;
@property(nonatomic, assign) CGFloat qyParm_tagFontSize; 
@property(nonatomic) UIEdgeInsets qyParm_padding; 
@property(nonatomic) UIEdgeInsets qyParm_tagTextPadding; 
- (void)addTags:(NSArray *)qyParm_tags;
- (void)addLabel:(NSString *)text tag:(NSInteger)tag;
- (void)remove:(NSString *)text;
- (void)changeTagStatus:(QQTagStyle)TagStyle string:(NSString *)string;
- (instancetype)initWith:(QQTagStyle)TagViewStyle;
@end
