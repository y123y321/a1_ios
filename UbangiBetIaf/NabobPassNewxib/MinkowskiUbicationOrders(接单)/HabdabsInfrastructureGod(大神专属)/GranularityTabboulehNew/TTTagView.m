
#import "TTTagView.h"

@implementation TTTagItem

- (void)setModel:(id)model
{
    _model = model;
    if ([model isKindOfClass:[NSString class]]) {
        [self setTitle:model forState:UIControlStateNormal];
    }
    if ([model isKindOfClass:[NSDictionary class]]) {
        NSString *title = [model objectForKey:kHMD("name")];

        [self setTitle:title forState:UIControlStateNormal];
    }
}

- (void)setSelected:(BOOL)selected
{
    [super setSelected:selected];
    if (selected) {
        [self setBackgroundColor:self.selectedBackgroundColor];
        [self.layer setBorderColor:self.selectedBorderColor.CGColor];
    } else {
        [self setBackgroundColor:self.ffPF_normalBackgroundColor];
        [self.layer setBorderColor:self.ffPF_normalBorderColor.CGColor];
    }
}


- (void)setFfPF_normalBackgroundColor:(UIColor *)ffPF_normalBackgroundColor
{
    _ffPF_normalBackgroundColor = ffPF_normalBackgroundColor;
    [self setBackgroundColor:_ffPF_normalBackgroundColor];
}

- (void)setFfPF_normalBorderColor:(UIColor *)ffPF_normalBorderColor
{
    _ffPF_normalBorderColor = ffPF_normalBorderColor;
    [self.layer setBorderColor:self.ffPF_normalBorderColor.CGColor];
}

@end

@interface TTTagView ()<UIScrollViewDelegate>


@property(nonatomic,strong) NSMutableArray <UIButton *> *ffPF_selectBtns;
@property(nonatomic,strong) UIPageControl *pageControl;

@end


@implementation TTTagView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        _ffPF_tagTextColor = [UIColor colorWithRed:41/255.0 green:51/255.0 blue:64/255.0 alpha:1.0];
        _ffPF_tagSelectedTextColor = [UIColor colorWithRed:41/255.0 green:51/255.0 blue:64/255.0 alpha:1.0];
        _ffPF_tagBorderColor = [UIColor colorWithRed:242/255.0 green:243/255.0 blue:244/255.0 alpha:1.0];
        _ffPF_tagSelectedBorderColor = [UIColor colorWithRed:3/255.0 green:155/255.0 blue:229/255.0 alpha:1.0];
        _ffPF_tagBackgroundColor = [UIColor colorWithRed:242/255.0 green:243/255.0 blue:244/255.0 alpha:1.0];
        _ffPF_tagSelectedBackgroundColor = [UIColor colorWithRed:242/255.0 green:243/255.0 blue:244/255.0 alpha:1.0];
        
        _pageIndicatorTintColor = [UIColor colorWithRed:242/255.0 green:243/255.0 blue:244/255.0 alpha:1.0];
        _currentPageIndicatorTintColor = [UIColor colorWithRed:3/255.0 green:155/255.0 blue:229/255.0 alpha:1.0];
        
        _ffPF_tagFont = [UIFont systemFontOfSize:12];
        _ffPF_tagSelectedFont = [UIFont systemFontOfSize:12];
        
        _lineSpacing = 10;
        _ffPF_itemSpacing = 6;
        
        _allowsSelection = YES;
        _allowsMultipleSelection = NO;
        _ffPF_pageControlEnabled = YES;
        
        _numberOfLines = 0;
        _ffPF_selectBtns = [NSMutableArray array];
        
        [self addSubview:self.scrollView];
        [self addSubview:self.pageControl];
    }
    return self;
}

- (void)setFfPF_tagsArray:(NSArray *)ffPF_tagsArray
{
    _ffPF_tagsArray = ffPF_tagsArray;
    if (!ffPF_tagsArray || !ffPF_tagsArray.count) {
        [self.scrollView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    }
    [self.ffPF_selectBtns removeAllObjects];
    for (int i = 0; i < ffPF_tagsArray.count; i++) {
        [self addTagWithModel:ffPF_tagsArray[i]];
    }
}


- (void)addTagWithModel:(id)model {
    CGRect frame = CGRectZero;
    if(self.scrollView.subviews && self.scrollView.subviews.count > 0) {
        frame = [self.scrollView.subviews lastObject].frame;
    }
    
    TTTagItem *item = [[TTTagItem alloc]initWithFrame:CGRectMake(0, 0, 28, 28)];
    item.model = model;
    
    NSMutableAttributedString* btnDefaultAttr = [[NSMutableAttributedString alloc]initWithString:item.titleLabel.text?:@""];



    [btnDefaultAttr addAttribute:NSFontAttributeName value:self.ffPF_tagFont range:NSMakeRange(0, item.titleLabel.text.length)];
    [btnDefaultAttr addAttribute:NSForegroundColorAttributeName value:self.ffPF_tagTextColor range:NSMakeRange(0, item.titleLabel.text.length)];
    [item setAttributedTitle:btnDefaultAttr forState:UIControlStateNormal];
    
    NSMutableAttributedString* btnSelectedAttr = [[NSMutableAttributedString alloc]initWithString:item.titleLabel.text?:@""];



    [btnSelectedAttr addAttribute:NSForegroundColorAttributeName value:self.ffPF_tagSelectedTextColor range:NSMakeRange(0, item.titleLabel.text.length)];
    [btnSelectedAttr addAttribute:NSFontAttributeName value:self.ffPF_tagSelectedFont range:NSMakeRange(0, item.titleLabel.text.length)];
    [item setAttributedTitle:btnSelectedAttr forState:UIControlStateSelected];
    
    [item setFfPF_normalBackgroundColor:self.ffPF_tagBackgroundColor];
    [item setSelectedBackgroundColor:self.ffPF_tagSelectedBackgroundColor];
    
    item.layer.cornerRadius = (self.cornerRadius != 0)?self.cornerRadius:28 / 2.f;
    item.layer.masksToBounds = YES;
    item.layer.borderWidth = 1;
    item.ffPF_normalBorderColor = self.ffPF_tagBorderColor;
    item.selectedBorderColor = self.ffPF_tagSelectedBorderColor;
    
    [item addTarget:self action:@selector(selectItem:) forControlEvents:UIControlEventTouchUpInside];
    
    item.contentEdgeInsets = UIEdgeInsetsMake(2, 9, 2, 9);
    [item sizeToFit];
    item.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    item.frame = CGRectMake(frame.origin.x, frame.origin.y, item.frame.size.width, item.frame.size.height);

    item.userInteractionEnabled = self.allowsSelection;
    item.userInteractionEnabled = self.ffPF_isCilk;
    
    [self.scrollView addSubview:item];
    
    if (self.selected) {
        item.selected = YES;
        [self.ffPF_selectBtns addObject:item];
        self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


    }
}

- (void)FFPf_addTag:(id)model
{
    [self addTagWithModel:model];
    if (![self.ffPF_tagsArray containsObject:model]) {
        _ffPF_tagsArray = [self.ffPF_tagsArray arrayByAddingObject:model];
    }
    [self updateTagViewLayout];
}

- (void)FFPf_removeTag:(id)model
{
    if (!self.scrollView.subviews.count) { return; }
    for (TTTagItem *item in self.scrollView.subviews) {
        if ([item.model isKindOfClass:[NSString class]] && [item.model isEqualToString:model]) {
            [self.ffPF_selectBtns removeObject:item];
            self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


            _ffPF_tagsArray = [self.scrollView.subviews valueForKeyPath:kHMD("model")];


            [item removeFromSuperview];
            break;
        }
        if ([item.model isKindOfClass:[NSDictionary class]] && [item.model isEqualToDictionary:model]) {
            [self.ffPF_selectBtns removeObject:item];
            self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


            _ffPF_tagsArray = [self.scrollView.subviews valueForKeyPath:kHMD("model")];


            [item removeFromSuperview];
            break;
        }
    }
    [self updateTagViewLayout];
}

- (void)selectItem:(UIButton *)sender
{
    
    if (self.ffPF_isCilk) {
        
        if (self.ffPF_cilkAction) {
            self.ffPF_cilkAction(sender.currentTitle);
        }
    }
    
    sender.selected = !sender.selected;
    if (!self.allowsMultipleSelection) {
        if (sender.selected) {
            for (UIButton *ffPF_btn in self.ffPF_selectBtns) {
                ffPF_btn.selected=NO;
            }
            [self.ffPF_selectBtns removeAllObjects];
            [self.ffPF_selectBtns addObject:sender];
            self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


        }else{
            [self.ffPF_selectBtns removeAllObjects];
            self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


        }
        [self checkButtonState];
        return;
    }
    if (sender.selected) {
        [self.ffPF_selectBtns addObject:sender];
        self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


    } else {
        [self.ffPF_selectBtns removeObject:sender];
        self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];


    }
    [self checkButtonState];
}

- (void)checkButtonState {
    int aHappyxdzBanBan_selectCount = 0;
    UIButton* selectedBtn = nil;
    for(int i=0;i < self.scrollView.subviews.count; i++){
        UIButton* ffPF_btn = self.scrollView.subviews[i];
        if(ffPF_btn.selected){
            aHappyxdzBanBan_selectCount++;
            selectedBtn = ffPF_btn;
        }
    }
    if ((aHappyxdzBanBan_selectCount == 1) && self.allowsSelection) {
        selectedBtn.userInteractionEnabled = YES;
    }else{
        for(int i=0;i < self.scrollView.subviews.count; i++){
            UIButton* ffPF_btn = self.scrollView.subviews[i];
            if(!ffPF_btn.userInteractionEnabled && self.allowsSelection){
                ffPF_btn.userInteractionEnabled = YES;
            }
        }
    }
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    CGPoint offset = self.scrollView.contentOffset;
    CGFloat w = self.scrollView.frame.size.width;
    
    int aHappyxdzBanBan_xzYuan_associativeIndex = (offset.x + w/2)/w;;
    self.pageControl.currentPage = index;
    
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    [self updateTagViewLayout];
}

- (CGSize)intrinsicContentSize
{
    return self.contentSize;
}

- (void)updateTagViewLayout
{
    NSArray *items = self.scrollView.subviews;
    if (items.count == 0) {
        _contentSize = CGSizeZero;
        return;
    }
    CGFloat itemH = kScaleWidth(28);
    CGFloat itemX = self.ffPF_itemSpacing;
    CGFloat itemY = self.lineSpacing;
    
    CGFloat marginX = self.ffPF_itemSpacing;
    CGFloat marginY = self.lineSpacing;
    
    CGRect frame = CGRectZero;
    NSInteger numberOfRows = 1;
    NSInteger page = 0;
    
    for(TTTagItem *item in items){
        if (self.ffPF_defaultSelectTags.count && [self.ffPF_defaultSelectTags containsObject:item.model]) {
            item.selected = YES;
            if (![self.ffPF_selectBtns containsObject:item]) {
                [self.ffPF_selectBtns addObject:item];
                self.ffPF_selectTags = [self.ffPF_selectBtns valueForKeyPath:kHMD("model")];

            }
        }
        frame = item.frame;
        frame.origin.x = itemX;
        frame.origin.y = itemY;
        frame.size.width = frame.size.width;
        frame.size.height = itemH;
        
        CGFloat itemW = CGRectGetMaxX(frame) + marginX - page * self.frame.size.width;
        if (itemW - self.frame.size.width >= 2 && self.numberOfLines != 1) { 
            frame.origin.y = CGRectGetMaxY(frame) + marginY;
            frame.origin.x = marginX + page * self.frame.size.width;
            itemY = frame.origin.y;
            if (self.numberOfLines != 0 && self.numberOfLines == numberOfRows) {
                page += 1;
                numberOfRows = 0; 
                frame.origin.x = page * self.frame.size.width + marginX;
                frame.origin.y = marginY;
                itemY = frame.origin.y;
                itemX = frame.origin.x;
            }
            numberOfRows++; 
        }
        itemX = CGRectGetMaxX(frame) + marginX;
        item.frame = frame;
    }
    if (self.numberOfLines == 1) {
        self.scrollView.pagingEnabled = NO;
        self.ffPF_pageControlEnabled = NO;
    }
    
    CGSize newContentSize = CGSizeZero;
    if (self.numberOfLines != 0 && page > 0) {
        self.scrollView.frame = CGRectMake(0, 0, self.frame.size.width, self.numberOfLines * itemH + marginY * (self.numberOfLines + 1));
        if (self.ffPF_pageControlEnabled) { 
            self.pageControl.numberOfPages = page+1;
            self.pageControl.frame = CGRectMake(0, CGRectGetMaxY(self.scrollView.frame), self.scrollView.frame.size.width, 20);
        }
        CGFloat pageControlH = self.ffPF_pageControlEnabled?20:0;
        self.scrollView.contentSize = CGSizeMake(self.frame.size.width*(page+1), self.scrollView.frame.size.height);
        newContentSize = CGSizeMake(self.scrollView.frame.size.width, CGRectGetMaxY(self.scrollView.frame)+pageControlH+marginY);
    } else {
        self.pageControl.frame = CGRectZero;
        self.scrollView.frame = CGRectMake(0, 0, self.frame.size.width, CGRectGetMaxY(frame)+marginY);
        if (self.numberOfLines == 1) {
            self.scrollView.contentSize = CGSizeMake(CGRectGetMaxX(frame) + marginY, self.scrollView.frame.size.height);
        } else {
            self.scrollView.contentSize = CGSizeMake(self.frame.size.width, self.scrollView.frame.size.height);
        }
        newContentSize = CGSizeMake(self.frame.size.width, CGRectGetMaxY(frame) + marginY);
    }
    if (!CGSizeEqualToSize(newContentSize, _contentSize)) {
        _contentSize = newContentSize;
        [self invalidateIntrinsicContentSize];
    }
}

- (UIScrollView *)scrollView
{
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] init];
        _scrollView.pagingEnabled = YES;
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.showsVerticalScrollIndicator = NO;
        _scrollView.delegate = self;
    }
    return _scrollView;
}

- (UIPageControl *)pageControl
{
    if (!_pageControl) {
        _pageControl = [[UIPageControl alloc] init];
        _pageControl.currentPage = 1;
        _pageControl.pageIndicatorTintColor = _pageIndicatorTintColor;
        _pageControl.currentPageIndicatorTintColor = _currentPageIndicatorTintColor;
    }
    return _pageControl;
}

- (id)copy
{
    return self;
}


@end
