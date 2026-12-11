

#import "QYCLA_CZHTagsView.h"




@interface CZHTagItem : UIButton

@property (nonatomic, assign) CGFloat qyParm_paddingWidth;
@property (nonatomic, assign) CZHTagsViewDisplayMode qyParm_displayMode;

+ (instancetype)czh_czh_tagItemWithPaddingWidth:(CGFloat)qyParm_paddingWidth qyParm_displayMode:(CZHTagsViewDisplayMode)qyParm_displayMode;

@end


@implementation CZHTagItem


+ (instancetype)czh_czh_tagItemWithPaddingWidth:(CGFloat)qyParm_paddingWidth qyParm_displayMode:(CZHTagsViewDisplayMode)qyParm_displayMode {
    return [[CZHTagItem alloc] initWithPaddingWidth:qyParm_paddingWidth qyParm_displayMode:qyParm_displayMode];
}

- (instancetype)initWithPaddingWidth:(CGFloat)qyParm_paddingWidth qyParm_displayMode:(CZHTagsViewDisplayMode)qyParm_displayMode {
    
    if (self = [super init]) {
        
        self.qyParm_paddingWidth = qyParm_paddingWidth;
        
        self.qyParm_displayMode = qyParm_displayMode;
        
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    if (self.qyParm_displayMode == CZHTagsViewDisplayModePaddingFirst) {
        
        self.titleLabel.width = self.width - self.qyParm_paddingWidth * 2;
        self.titleLabel.left = self.qyParm_paddingWidth;
        
    } else {
        self.titleLabel.width = self.width;
        self.titleLabel.left = 0;
    }
    
}

@end;


@interface QYCLA_CZHTagsView ()

@property (nonatomic, assign) CGFloat qyParm_marginWidthForItem;
@property (nonatomic, assign) CGFloat qyParm_marginHeightForRow;
@property (nonatomic, assign) CGFloat heightForItem;
@property (nonatomic, assign) CGFloat qyParm_paddingWidthForItem;
@property (nonatomic, assign) UIEdgeInsets qyParm_insetForTagsView;

@property (nonatomic, assign) CGFloat qyParm_borderWidthForItem;
@property (nonatomic, assign) CGFloat qyParm_cornerRadiusForItem;
@property (nonatomic, strong) UIFont *qyParm_fontForItem;

@property (nonatomic, strong) UIColor *qyParm_textColorForItem;
@property (nonatomic, strong) UIColor *qyParm_selectTextColorForItem;

@property (nonatomic, strong) UIColor *qyParm_borderColorForItem;
@property (nonatomic, strong) UIColor *qyParm_backgroundColorForItem;

@property (nonatomic, strong) UIColor *qyParm_selectBorderColorForItem;
@property (nonatomic, strong) UIColor *qyParm_selectBackgroundColorForItem;

@property (nonatomic, strong) NSArray *qyParm_tagsArray;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, assign) CZHTagsViewStyle style;
@property (nonatomic, assign) CZHTagsViewSelectMode qyParm_selectMode;
@property (nonatomic, assign) CZHTagsViewDisplayMode qyParm_displayMode;
@property (nonatomic, strong) CZHTagItem *qyParm_selectItem;
@property (nonatomic, strong) NSMutableArray *qyParm_selectTagsArray;
@property (nonatomic, assign) CGFloat qyParm_originHeight;

@end



@implementation QYCLA_CZHTagsView


- (NSMutableArray *)qyParm_selectTagsArray {
    if (!_qyParm_selectTagsArray) {
        _qyParm_selectTagsArray = [NSMutableArray array];
    }
    return _qyParm_selectTagsArray;
}


- (instancetype)initWithFrame:(CGRect)frame {
    
    return [[QYCLA_CZHTagsView alloc] initWithFrame:frame style:CZHTagsViewStyleDefault];
    
}

- (instancetype)init {

    return [[QYCLA_CZHTagsView alloc] initWithFrame:CGRectZero style:CZHTagsViewStyleDefault];

}

- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style {
    
    return [[QYCLA_CZHTagsView alloc] initWithFrame:frame style:style qyParm_selectMode:CZHTagsViewSelectModeSingle];
}

- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style qyParm_selectMode:(CZHTagsViewSelectMode)qyParm_selectMode {
    

    return [[QYCLA_CZHTagsView alloc] initWithFrame:frame style:style qyParm_selectMode:qyParm_selectMode qyParm_displayMode:style == CZHTagsViewStyleFit ? CZHTagsViewDisplayModeContentFirst : CZHTagsViewDisplayModePaddingFirst];
    
}

- (instancetype)initWithFrame:(CGRect)frame style:(CZHTagsViewStyle)style qyParm_selectMode:(CZHTagsViewSelectMode)qyParm_selectMode qyParm_displayMode:(CZHTagsViewDisplayMode)qyParm_displayMode {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_originHeight = frame.size.height;
        
        self.style = style;
        
        self.qyParm_displayMode = qyParm_displayMode;
        
        self.qyParm_selectMode = qyParm_selectMode;
        
        [self czh_initialize];
        
        [self czh_setView];
        
    }
    return self;
}


- (void)czh_initialize {
    
    self.qyParm_insetForTagsView = UIEdgeInsetsMake(0, 0, 0, 0);
    self.qyParm_marginWidthForItem = 10;
    self.qyParm_marginHeightForRow = 10;
    self.heightForItem = 30;
    self.qyParm_paddingWidthForItem = self.style == CZHTagsViewStyleFit ? 0 : 5;
    self.qyParm_fontForItem = [UIFont systemFontOfSize:15];
    
    self.qyParm_cornerRadiusForItem = 5;
    self.qyParm_borderWidthForItem = 1;
    
    self.qyParm_borderColorForItem = [UIColor blackColor];
    self.qyParm_backgroundColorForItem = [UIColor clearColor];
    
    self.qyParm_selectBorderColorForItem = [UIColor blackColor];
    self.qyParm_selectBackgroundColorForItem = [UIColor clearColor];
    
    self.qyParm_textColorForItem = [UIColor blackColor];
    self.qyParm_selectTextColorForItem = [UIColor blackColor];
    
}

- (void)czh_setView {
    
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [self addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    UIView *containerView = [[UIView alloc] init];
    [scrollView addSubview:containerView];
    self.containerView = containerView;
    
    
}


- (void)reloadData {
    
    [self setDataSource:self.dataSource];
    
}

- (void)setDataSource:(id<CZHTagsViewDataSource>)dataSource {
    _dataSource = dataSource;
    if (_dataSource && [_dataSource respondsToSelector:@selector(czh_tagsArrayInTagsView:)]) {
        
        NSArray *qyParm_tagsArray = [_dataSource czh_tagsArrayInTagsView:self];
        
        
        
            self.qyParm_tagsArray = qyParm_tagsArray;
    }
}



- (void)setDelegate:(id<CZHTagsViewDelegate>)delegate {
    _delegate = delegate;
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_insetForTagsView:)]) {
        UIEdgeInsets qyParm_insetForTagsView = [_delegate czh_insetForTagsView:self];
        
        self.qyParm_insetForTagsView = qyParm_insetForTagsView;
        
 
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_marginWithForItemInTagsView:)]) {
        CGFloat qyParm_marginWidthForItem = [_delegate czh_marginWithForItemInTagsView:self];
        
        self.qyParm_marginWidthForItem = qyParm_marginWidthForItem;
        
        kLog(@"--qyParm_marginWidthForItem=%f", qyParm_marginWidthForItem);
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_marginHeightForRowInTagsView:)]) {
        
        CGFloat qyParm_marginHeightForRow = [_delegate czh_marginHeightForRowInTagsView:self];
        
        self.qyParm_marginHeightForRow = qyParm_marginHeightForRow;
        
        kLog(@"--qyParm_marginHeightForRow=%f", qyParm_marginHeightForRow);
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_heightForItemInTagsView:)]) {
        
        CGFloat heightForItem = [_delegate czh_heightForItemInTagsView:self];
        
        self.heightForItem = heightForItem;
        
        kLog(@"--heightForItem=%f", heightForItem);
        
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_paddingWidthForItemInTagsView:)]) {
        
        CGFloat qyParm_paddingWidthForItem = [_delegate czh_paddingWidthForItemInTagsView:self];
        
        self.qyParm_paddingWidthForItem = qyParm_paddingWidthForItem;
        
        kLog(@"--qyParm_paddingWidthForItem=%f", qyParm_paddingWidthForItem);
        
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_borderWidthForItemInTagsView:)]) {
        CGFloat qyParm_borderWidthForItem = [_delegate czh_borderWidthForItemInTagsView:self];
        
        self.qyParm_borderWidthForItem = qyParm_borderWidthForItem;
    }

    if (_delegate && [_delegate respondsToSelector:@selector(czh_cornerRadiusForItemInTagsView:)]) {
        CGFloat qyParm_cornerRadiusForItem = [_delegate czh_cornerRadiusForItemInTagsView:self];
        
        self.qyParm_cornerRadiusForItem = qyParm_cornerRadiusForItem;
    }
    

    if (_delegate && [_delegate respondsToSelector:@selector(czh_fontForItemInTagsView:)]) {
        UIFont *qyParm_fontForItem = [_delegate czh_fontForItemInTagsView:self];
        
        self.qyParm_fontForItem = qyParm_fontForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_textColorForItemInTagsView:)]) {
        UIColor *qyParm_textColorForItem = [_delegate czh_textColorForItemInTagsView:self];
        
        self.qyParm_textColorForItem = qyParm_textColorForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_selectTextColorForItemInTagsView:)]) {
        UIColor *qyParm_selectTextColorForItem = [_delegate czh_selectTextColorForItemInTagsView:self];
        
        self.qyParm_selectTextColorForItem = qyParm_selectTextColorForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_backgroundColorForItemInTagsView:)]) {
        UIColor *qyParm_backgroundColorForItem = [_delegate czh_backgroundColorForItemInTagsView:self];
        
        self.qyParm_backgroundColorForItem = qyParm_backgroundColorForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_borderColorForItemInTagsView:)]) {
        UIColor *qyParm_borderColorForItem = [_delegate czh_borderColorForItemInTagsView:self];
        
        self.qyParm_borderColorForItem = qyParm_borderColorForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_selectBackgroundColorForItemInTagsView:)]) {
        UIColor *qyParm_selectBackgroundColorForItem = [_delegate czh_selectBackgroundColorForItemInTagsView:self];
        
        self.qyParm_selectBackgroundColorForItem = qyParm_selectBackgroundColorForItem;
    }
    
    if (_delegate && [_delegate respondsToSelector:@selector(czh_selectBorderColorForItemInTagsView:)]) {
        UIColor *qyParm_selectBorderColorForItem = [_delegate czh_selectBorderColorForItemInTagsView:self];
        
        self.qyParm_selectBorderColorForItem = qyParm_selectBorderColorForItem;
    }
    
    [self reloadData];
    
}




- (void)setQyParm_tagsArray:(NSArray *)qyParm_tagsArray {
    _qyParm_tagsArray = qyParm_tagsArray;
    
    [self.containerView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {

        [obj removeFromSuperview];
        obj = nil;
    }];
    
    
    if (self.style == CZHTagsViewStyleDefault) {
        
        [self czh_layoutWithDefaultStyle];
        
    } else if (self.style == CZHTagsViewStyleFit) {

        [self czh_layoutWithFitStyle];
    }
}



- (void)czh_layoutWithFitStyle {
    
    CGFloat tagsMinPadding = self.qyParm_paddingWidthForItem;
    CGFloat tagsMargin = self.qyParm_marginWidthForItem;
    CGFloat tagsLineSpacing = self.qyParm_marginHeightForRow;
    UIFont *tagsFont = self.qyParm_fontForItem;
    
    CGFloat containerViewWidth = self.width;
    
    
    CGFloat nextTagsW = 0;
    CGFloat nextTagsX = 0;
    CGFloat currentTagsW = 0;
    CGFloat currentTagsX = self.qyParm_insetForTagsView.left;
 
    CGFloat moreWidth = 0;  
    
    NSMutableArray *lastIndexs = [NSMutableArray array];
    NSMutableArray *moreWidths = [NSMutableArray array];
    
    for (NSInteger i=0; i<_qyParm_tagsArray.count; i++) {
        
        NSString *currentTags = self.qyParm_tagsArray[i];
        
        currentTagsW = [currentTags qyFunc_sizeWithFont:tagsFont].width + tagsMinPadding * 2;
        
        if (i < self.qyParm_tagsArray.count - 1) {
            
            NSString *nextTags = self.qyParm_tagsArray[i + 1];
            
            nextTagsW = [nextTags qyFunc_sizeWithFont:tagsFont].width  + tagsMinPadding * 2;
        }
        
        nextTagsX = currentTagsX + currentTagsW + tagsMargin;
        
        if (nextTagsX + nextTagsW + self.qyParm_insetForTagsView.right > containerViewWidth) {
            
            moreWidth = containerViewWidth - nextTagsX - self.qyParm_insetForTagsView.right;
            
            [lastIndexs addObject:[NSNumber numberWithInteger:i]];
            [moreWidths addObject:[NSNumber numberWithFloat:moreWidth]];
            
            nextTagsX = self.qyParm_insetForTagsView.left;
            
        }
        
        currentTagsX = nextTagsX;
        
        if (i == _qyParm_tagsArray.count -1) {
            if (![lastIndexs containsObject:[NSNumber numberWithInteger:i]]) {
                [lastIndexs addObject:[NSNumber numberWithInteger:i]];
                [moreWidths addObject:[NSNumber numberWithFloat:0]];
            }
        }
        
    }
    
    
    NSInteger location = 0;  
    NSInteger length = 0;    
    CGFloat averageW = 0;    
    CGFloat tagW = 0;
    CGFloat tagH = self.heightForItem;
    
    for (NSInteger i = 0; i < lastIndexs.count; i++) {
        
        NSInteger lastIndex = [lastIndexs[i] integerValue];
        if (i == 0) {
            length = lastIndex + 1;
        }else{
            length = [lastIndexs[i] integerValue] - [lastIndexs[i-1] integerValue];
        }
        NSArray *newArr = [_qyParm_tagsArray subarrayWithRange:NSMakeRange(location, length)];
        
        averageW = [moreWidths[i] floatValue] / newArr.count;
        CGFloat tagX = self.qyParm_insetForTagsView.left;
        CGFloat tagY = (tagsLineSpacing + tagH) * i + self.qyParm_insetForTagsView.top;
        
        for (NSInteger j = 0; j < newArr.count; j++) {
            
            NSString *currentTags = newArr[j];
            
            tagW = [currentTags qyFunc_sizeWithFont:tagsFont].width + averageW + tagsMinPadding * 2;
            
            
            [self czh_setUpTagItemWithTag:location + j frame:CGRectMake(tagX, tagY, tagW, tagH) title:currentTags];
            
            
            tagX += (tagW + tagsMargin);
        }
        location = lastIndex + 1;
    }

    CGFloat height = (tagH + tagsLineSpacing) * lastIndexs.count - tagsLineSpacing + self.qyParm_insetForTagsView.top + self.qyParm_insetForTagsView.bottom;
    
    self.containerView.frame = CGRectMake(0, 0, containerViewWidth, height);

    self.scrollView.contentSize = CGSizeMake(0, height);
    
    if (self.qyParm_originHeight <= 0) {
        self.scrollView.height = height;
        
        self.height = height;
    }

}


- (void)czh_layoutWithDefaultStyle {
    
    
    CGFloat tagsMinPadding = self.qyParm_paddingWidthForItem;
    CGFloat tagsMargin = self.qyParm_marginWidthForItem;
    CGFloat tagsLineSpacing = self.qyParm_marginHeightForRow;
    
    UIFont *tagsFont = self.qyParm_fontForItem;
    
    CGFloat tagsHeight = self.heightForItem;
    
    CGFloat containerViewWidth = self.width;
    
    CGFloat tagsMaxWidth = containerViewWidth - self.qyParm_insetForTagsView.left - self.qyParm_insetForTagsView.right;
    
    CGFloat nextTagsW = 0;
    CGFloat nextTagsX = 0;
    CGFloat nextTagsY = self.qyParm_insetForTagsView.top;
    CGFloat currentTagsW = 0;
    CGFloat currentTagsX = self.qyParm_insetForTagsView.left;
    CGFloat currentTagsY = self.qyParm_insetForTagsView.top;
    CGFloat currentTagsH = tagsHeight;
    
    for (NSInteger i = 0; i < self.qyParm_tagsArray.count; i++) {
        
        
        NSString *currentTags = self.qyParm_tagsArray[i];
        
        currentTagsW = [currentTags qyFunc_sizeWithFont:tagsFont].width + tagsMinPadding * 2;
        
        if (i < self.qyParm_tagsArray.count - 1) {
            
            NSString *nextTags = self.qyParm_tagsArray[i + 1];
            
            nextTagsW = [nextTags qyFunc_sizeWithFont:tagsFont].width + tagsMinPadding * 2;
        }
        
        nextTagsX = currentTagsX + currentTagsW + tagsMargin;
        
        if (nextTagsX + nextTagsW + self.qyParm_insetForTagsView.right > containerViewWidth) {
            
            nextTagsX = self.qyParm_insetForTagsView.left;
            nextTagsY = currentTagsY + tagsHeight + tagsLineSpacing;
            
            if (currentTagsW > tagsMaxWidth) {
                currentTagsW = tagsMaxWidth;
            }
        }
        
        [self czh_setUpTagItemWithTag:i frame:CGRectMake(currentTagsX, currentTagsY, currentTagsW, currentTagsH) title:currentTags];
 
        currentTagsX = nextTagsX;
        currentTagsY = nextTagsY;
    }
    
    currentTagsY =  currentTagsY - tagsLineSpacing + self.qyParm_insetForTagsView.bottom;
    
    self.containerView.frame = CGRectMake(0, 0, containerViewWidth, currentTagsY);
    
    self.scrollView.contentSize = CGSizeMake(0, currentTagsY);
    
    if (self.qyParm_originHeight <= 0) {
        
        self.scrollView.height = currentTagsY;
        
        self.height = currentTagsY;
    }
}


- (void)czh_setUpTagItemWithTag:(NSInteger)tag frame:(CGRect)frame title:(NSString *)title {
    
    CZHTagItem *tagItem = [CZHTagItem czh_czh_tagItemWithPaddingWidth:self.qyParm_paddingWidthForItem qyParm_displayMode:self.qyParm_displayMode];
    tagItem.tag = tag;
    tagItem.frame = frame;
    [tagItem setTitle:title forState:UIControlStateNormal];
    [tagItem setTitleColor:self.qyParm_textColorForItem forState:UIControlStateNormal];
    [tagItem setTitleColor:self.qyParm_selectTextColorForItem forState:UIControlStateSelected];
    tagItem.titleLabel.font = self.qyParm_fontForItem;
    tagItem.layer.cornerRadius = self.qyParm_cornerRadiusForItem;
    tagItem.layer.borderWidth = self.qyParm_borderWidthForItem;
    tagItem.layer.borderColor = self.qyParm_borderColorForItem.CGColor;
    tagItem.layer.masksToBounds = YES;
    tagItem.selected = NO;
    [tagItem setBackgroundImage:[UIImage imageWithColor:self.qyParm_backgroundColorForItem] forState:UIControlStateNormal];
    [tagItem setBackgroundImage:[UIImage imageWithColor:self.qyParm_selectBackgroundColorForItem] forState:UIControlStateSelected];
    tagItem.backgroundColor = self.qyParm_backgroundColorForItem;
    [tagItem addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [_containerView addSubview:tagItem];
}


- (void)buttonClick:(CZHTagItem *)sender {

    
    sender.selected = !sender.selected;
    
    if (self.qyParm_selectMode == CZHTagsViewSelectModeSingle) {
        if (self.delegate && [self.delegate respondsToSelector:@selector(czh_tagsView:didSelectItemWithSelectTagsArray:)]) {
            [self.delegate czh_tagsView:self didSelectItemWithSelectTagsArray:@[[self.qyParm_tagsArray objectAtIndex:sender.tag]]];
        }
    } else {
        
        if (sender.selected == YES) {
            sender.layer.borderColor = self.qyParm_selectBorderColorForItem.CGColor;
            [self.qyParm_selectTagsArray addObject:[self.qyParm_tagsArray objectAtIndex:sender.tag]];
        } else {
            sender.layer.borderColor = self.qyParm_borderColorForItem.CGColor;
            [self.qyParm_selectTagsArray removeObject:[self.qyParm_tagsArray objectAtIndex:sender.tag]];
        }
        
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(czh_tagsView:didSelectItemWithSelectTagsArray:)]) {
            [self.delegate czh_tagsView:self didSelectItemWithSelectTagsArray:self.qyParm_selectTagsArray];
        }
        
    }
    
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.scrollView.frame = self.bounds;
    
 
}

@end
