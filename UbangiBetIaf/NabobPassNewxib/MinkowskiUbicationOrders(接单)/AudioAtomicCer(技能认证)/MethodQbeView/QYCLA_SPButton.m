
#import "QYCLA_SPButton.h"

@implementation QYCLA_SPButton

- (instancetype)initWithImagePosition:(SPButtonImagePosition)imagePosition {
    if (self = [super init]) {
        self.imagePosition = imagePosition;
    }
    return self;
}


- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self initialize];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder {
    if (self = [super initWithCoder:aDecoder]) {
        [self initialize];
    }
    return self;
}

- (void)initialize {
    _imagePosition = SPButtonImagePositionLeft;
    _imageTitleSpace = 0.0;
}

- (CGRect)imageRectForContentRect:(CGRect)contentRect {
    CGRect imageRect = [super imageRectForContentRect:contentRect];
    CGRect titleRect = [super titleRectForContentRect:contentRect];
    if (!self.currentTitle) { 
        return imageRect;
    }
    switch (self.imagePosition) {
        case SPButtonImagePositionLeft: { 
            imageRect = [self imageRectImageAtLeftForContentRect:contentRect imageRect:imageRect titleRect:titleRect];
        }
            break;
        case SPButtonImagePositionRight: {
            imageRect = [self imageRectImageAtRightForContentRect:contentRect imageRect:imageRect titleRect:titleRect];
        }
            break;
        case SPButtonImagePositionTop: {
            imageRect = [self imageRectImageAtTopForContentRect:contentRect imageRect:imageRect titleRect:titleRect];
        }
            break;
        case SPButtonImagePositionBottom: {
            imageRect = [self imageRectImageAtBottomForContentRect:contentRect imageRect:imageRect titleRect:titleRect];
        }
            break;
    }
    return imageRect;
}

- (CGRect)titleRectForContentRect:(CGRect)contentRect {
    CGRect titleRect = [super titleRectForContentRect:contentRect];
    CGRect imageRect = [super imageRectForContentRect:contentRect];
    if (!self.currentImage) {  
        return titleRect;
    }
    switch (self.imagePosition) {
        case SPButtonImagePositionLeft: {
            titleRect = [self titleRectImageAtLeftForContentRect:contentRect titleRect:titleRect imageRect:imageRect];
        }
            break;
        case SPButtonImagePositionRight: {
            titleRect = [self titleRectImageAtRightForContentRect:contentRect titleRect:titleRect imageRect:imageRect];
        }
            break;
        case SPButtonImagePositionTop: {
            titleRect = [self titleRectImageAtTopForContentRect:contentRect titleRect:titleRect imageRect:imageRect];
        }
            break;
        case SPButtonImagePositionBottom: {
            titleRect = [self titleRectImageAtBottomForContentRect:contentRect titleRect:titleRect imageRect:imageRect];
        }
            break;
    }
    return titleRect;
    
}

- (void)sizeToFit {
    [super sizeToFit];
    
    CGRect myFrame = self.frame;
    switch (self.imagePosition) {
        case SPButtonImagePositionLeft:
        case SPButtonImagePositionRight: 
            myFrame.size.width = self.frame.size.width + _imageTitleSpace;
            break;
        case SPButtonImagePositionTop:
        case SPButtonImagePositionBottom: {
            CGFloat imageFitWidth = self.contentEdgeInsets.left + self.currentImage.size.width + self.contentEdgeInsets.right;
            CGFloat titleFitWidth = self.contentEdgeInsets.left + [self calculateTitleSizeForSystemTitleSize:CGSizeMake(0, 0)].width + self.contentEdgeInsets.right;
            myFrame.size.width = MAX(imageFitWidth, titleFitWidth);
            myFrame.size.height = self.contentEdgeInsets.top + self.currentImage.size.height + [self calculateTitleSizeForSystemTitleSize:CGSizeMake(0, 0)].height + self.contentEdgeInsets.bottom + _imageTitleSpace;
        }
            break;
        default:
            break;
    }
    
    self.frame = myFrame;
}



- (CGRect)imageRectImageAtLeftForContentRect:(CGRect)contentRect imageRect:(CGRect)imageRect titleRect:(CGRect)titleRect {
    CGPoint imageOrigin = imageRect.origin;
    CGSize imageSize = imageRect.size;
    
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: 
            imageOrigin.x = imageOrigin.x - _imageTitleSpace*0.5;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            imageOrigin.x = imageOrigin.x - _imageTitleSpace;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            imageOrigin.x = imageOrigin.x - _imageTitleSpace*0.5;
            break;
        default: 
            break;
    }
    imageRect.size = imageSize;
    imageRect.origin = imageOrigin;
    return imageRect;
}

- (CGRect)titleRectImageAtLeftForContentRect:(CGRect)contentRect titleRect:(CGRect)titleRect imageRect:(CGRect)imageRect {
    CGPoint titleOrigin = titleRect.origin;
    CGSize qyParm_titleSize = titleRect.size;
    
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: { 
            titleOrigin.x = titleOrigin.x + _imageTitleSpace * 0.5;
        }
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: { 
            titleOrigin.x = titleOrigin.x + _imageTitleSpace;
        }
            break;
        case UIControlContentHorizontalAlignmentFill: 
            titleOrigin.x = titleOrigin.x + _imageTitleSpace * 0.5;
            break;
        default: 
            break;
    }
    
    titleRect.size = qyParm_titleSize;
    titleRect.origin = titleOrigin;
    return titleRect;
}


- (CGRect)imageRectImageAtRightForContentRect:(CGRect)contentRect imageRect:(CGRect)imageRect titleRect:(CGRect)titleRect {
    
    CGFloat imageSafeWidth = contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right;
    if (imageRect.size.width >= imageSafeWidth) {
        return imageRect;
    }
    
    CGPoint imageOrigin = imageRect.origin;
    CGSize imageSize = imageRect.size;
    CGSize qyParm_titleSize = titleRect.size;
    
    if (imageSize.width + qyParm_titleSize.width > imageSafeWidth) {
        imageSize.width = imageSize.width - (imageSize.width + qyParm_titleSize.width - imageSafeWidth);
    }
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    qyParm_titleSize = [self calculateTitleSizeForSystemTitleSize:qyParm_titleSize];
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: 
            imageOrigin.x = (contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right - (imageSize.width + qyParm_titleSize.width))/2.0 + qyParm_titleSize.width + self.contentEdgeInsets.left + self.imageEdgeInsets.left + _imageTitleSpace * 0.5;
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            imageOrigin.x = self.contentEdgeInsets.left + self.imageEdgeInsets.left + qyParm_titleSize.width + _imageTitleSpace;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            imageOrigin.x = buttonWidth - imageSize.width - self.imageEdgeInsets.right - self.contentEdgeInsets.right;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            imageOrigin.x = buttonWidth - imageSize.width - self.imageEdgeInsets.right - self.contentEdgeInsets.right + _imageTitleSpace * 0.5;
            break;
    }
    imageRect.size = imageSize;
    imageRect.origin = imageOrigin;
    return imageRect;
}

- (CGRect)titleRectImageAtRightForContentRect:(CGRect)contentRect titleRect:(CGRect)titleRect imageRect:(CGRect)imageRect {
    
    CGPoint titleOrigin = titleRect.origin;
    CGSize qyParm_titleSize = titleRect.size;
    CGSize imageSize = imageRect.size;
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: 
            titleOrigin.x = (contentRect.size.width - self.titleEdgeInsets.left - self.titleEdgeInsets.right - (imageSize.width + qyParm_titleSize.width))/2.0 + self.contentEdgeInsets.left + self.titleEdgeInsets.left - _imageTitleSpace * 0.5;
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            titleOrigin.x = self.contentEdgeInsets.left + self.titleEdgeInsets.left;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            titleOrigin.x = buttonWidth - (qyParm_titleSize.width + self.currentImage.size.width) - self.titleEdgeInsets.right - self.contentEdgeInsets.right - _imageTitleSpace;
            break;
        case UIControlContentHorizontalAlignmentFill:
            titleOrigin.x = buttonWidth - (qyParm_titleSize.width + self.currentImage.size.width) - self.titleEdgeInsets.right - self.contentEdgeInsets.right - _imageTitleSpace * 0.5;
            break;
    }
    titleRect.size = qyParm_titleSize;
    titleRect.origin = titleOrigin;
    return titleRect;
}


- (CGRect)imageRectImageAtTopForContentRect:(CGRect)contentRect imageRect:(CGRect)imageRect titleRect:(CGRect)titleRect {
    CGPoint imageOrigin = imageRect.origin;
    CGSize imageSize = self.currentImage.size;
    CGSize qyParm_titleSize = [self calculateTitleSizeForSystemTitleSize:titleRect.size];
    
    CGFloat imageSafeWidth = contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right;
    CGFloat imageSafeHeight = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom;

    if (imageSize.width > imageSafeWidth) {
        imageSize.width = imageSafeWidth;
    }
    if (imageSize.height > imageSafeHeight) {
        imageSize.height = imageSafeHeight;
    }
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    CGFloat buttonHeight = contentRect.size.height + self.contentEdgeInsets.top + self.contentEdgeInsets.bottom;
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: {
            imageOrigin.x = (contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right - imageSize.width) / 2.0 + self.contentEdgeInsets.left + self.imageEdgeInsets.left;
        }
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            imageOrigin.x = self.contentEdgeInsets.left + self.imageEdgeInsets.left;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            imageOrigin.x = buttonWidth - imageSize.width - self.imageEdgeInsets.right - self.contentEdgeInsets.right;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            imageOrigin.x = self.contentEdgeInsets.left + self.imageEdgeInsets.left;
            imageSize.width = imageSafeWidth; 
            break;
    }
    
    CGFloat imageTitleLimitMaxH = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom;
    if (imageSize.height < imageTitleLimitMaxH) {
        if (qyParm_titleSize.height + imageSize.height > imageTitleLimitMaxH) {
            CGFloat beyondValue = qyParm_titleSize.height + self.currentImage.size.height - imageTitleLimitMaxH;
            imageSize.height = imageSize.height - beyondValue;
        }
    }
    
    switch (self.contentVerticalAlignment) {
        case UIControlContentVerticalAlignmentCenter: 
            imageOrigin.y =  (contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom - (imageSize.height + qyParm_titleSize.height)) / 2.0 + self.contentEdgeInsets.top + self.imageEdgeInsets.top - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentTop: 
            imageOrigin.y = self.contentEdgeInsets.top + self.imageEdgeInsets.top - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentBottom: 
            imageOrigin.y = buttonHeight - (imageSize.height + qyParm_titleSize.height) - self.contentEdgeInsets.bottom - self.imageEdgeInsets.bottom - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentFill: 
            imageOrigin.y = self.contentEdgeInsets.top + self.imageEdgeInsets.top - _imageTitleSpace * 0.5;
            imageSize.height = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom - [self calculateTitleSizeForSystemTitleSize:qyParm_titleSize].height;
            break;
    }
    imageRect.size = imageSize;
    imageRect.origin = imageOrigin;
    return imageRect;
}

- (CGRect)titleRectImageAtTopForContentRect:(CGRect)contentRect titleRect:(CGRect)titleRect imageRect:(CGRect)imageRect {
    CGPoint titleOrigin = titleRect.origin;
    CGSize imageSize = self.currentImage.size;
    CGSize qyParm_titleSize = [self calculateTitleSizeForSystemTitleSize:titleRect.size];
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    CGFloat buttonHeight = contentRect.size.height + self.contentEdgeInsets.top + self.contentEdgeInsets.bottom;
    
    if (imageSize.height + qyParm_titleSize.height > contentRect.size.height) {
        imageSize.height = self.currentImage.size.height - (self.currentImage.size.height + qyParm_titleSize.height - contentRect.size.height);
    }
    CGFloat titleSafeWidth = contentRect.size.width - self.titleEdgeInsets.left - self.titleEdgeInsets.right;
    if (qyParm_titleSize.width > titleSafeWidth) {
        qyParm_titleSize.width = titleSafeWidth;
    }
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: {
            
            titleOrigin.x = (titleSafeWidth - qyParm_titleSize.width) / 2.0 + self.contentEdgeInsets.left + self.titleEdgeInsets.left;
        }
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            titleOrigin.x = self.contentEdgeInsets.left + self.titleEdgeInsets.left;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            titleOrigin.x = buttonWidth - qyParm_titleSize.width - self.titleEdgeInsets.right - self.contentEdgeInsets.right;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            titleOrigin.x = self.contentEdgeInsets.left + self.titleEdgeInsets.left;
            break;
    }
    
    if (qyParm_titleSize.height > contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom) {
        qyParm_titleSize.height = contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom;
    }
    
    switch (self.contentVerticalAlignment) {
        case UIControlContentVerticalAlignmentCenter: {
            titleOrigin.y =  (contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom - (imageSize.height + qyParm_titleSize.height)) / 2.0 + imageSize.height + self.contentEdgeInsets.top + self.titleEdgeInsets.top + _imageTitleSpace * 0.5;
        }
            break;
        case UIControlContentVerticalAlignmentTop: 
            titleOrigin.y = self.contentEdgeInsets.top + self.titleEdgeInsets.top + imageSize.height + _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentBottom: 
            titleOrigin.y = buttonHeight - qyParm_titleSize.height - self.contentEdgeInsets.bottom - self.titleEdgeInsets.bottom+ _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentFill: 
            titleOrigin.y = buttonHeight - qyParm_titleSize.height - self.contentEdgeInsets.bottom - self.titleEdgeInsets.bottom + _imageTitleSpace * 0.5;
            break;
    }
    
    titleRect.size = qyParm_titleSize;
    titleRect.origin = titleOrigin;
    return titleRect;
}


- (CGRect)imageRectImageAtBottomForContentRect:(CGRect)contentRect imageRect:(CGRect)imageRect titleRect:(CGRect)titleRect {
    CGPoint imageOrigin = imageRect.origin;
    CGSize imageSize = self.currentImage.size;
    CGSize qyParm_titleSize = [self calculateTitleSizeForSystemTitleSize:titleRect.size];
    
    CGFloat imageSafeWidth = contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right;
    CGFloat imageSafeHeight = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom;

    if (imageSize.width > imageSafeWidth) {
        imageSize.width = imageSafeWidth;
    }
    if (imageSize.height > imageSafeHeight) {
        imageSize.height = imageSafeHeight;
    }
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    CGFloat buttonHeight = contentRect.size.height + self.contentEdgeInsets.top + self.contentEdgeInsets.bottom;
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: {
            imageOrigin.x = (contentRect.size.width - self.imageEdgeInsets.left - self.imageEdgeInsets.right - imageSize.width) / 2.0 + self.contentEdgeInsets.left + self.imageEdgeInsets.left;
        }
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            imageOrigin.x = self.contentEdgeInsets.left + self.imageEdgeInsets.left;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            imageOrigin.x = buttonWidth - imageSize.width - self.imageEdgeInsets.right - self.contentEdgeInsets.right;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            imageOrigin.x = self.contentEdgeInsets.left + self.imageEdgeInsets.left;
            imageSize.width = imageSafeWidth; 
            break;
    }
    
    CGFloat imageTitleLimitMaxH = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom;
    if (imageSize.height < imageTitleLimitMaxH) {
        if (qyParm_titleSize.height + imageSize.height > imageTitleLimitMaxH) {
            CGFloat beyondValue = qyParm_titleSize.height + self.currentImage.size.height - imageTitleLimitMaxH;
            imageSize.height = imageSize.height - beyondValue;
        }
    }
    switch (self.contentVerticalAlignment) {
        case UIControlContentVerticalAlignmentCenter: 
            imageOrigin.y =  (contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom - (imageSize.height + qyParm_titleSize.height)) / 2.0 + qyParm_titleSize.height + self.contentEdgeInsets.top + self.imageEdgeInsets.top + _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentTop: 
            imageOrigin.y = self.contentEdgeInsets.top + self.imageEdgeInsets.top + qyParm_titleSize.height + _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentBottom: 
            imageOrigin.y = buttonHeight - imageSize.height - self.contentEdgeInsets.bottom - self.imageEdgeInsets.bottom + _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentFill: 
            imageSize.height = contentRect.size.height - self.imageEdgeInsets.top - self.imageEdgeInsets.bottom - [self calculateTitleSizeForSystemTitleSize:qyParm_titleSize].height;
            imageOrigin.y = buttonHeight - imageSize.height - self.contentEdgeInsets.bottom - self.imageEdgeInsets.bottom + _imageTitleSpace * 0.5;
            break;
    }
    
    imageRect.size = imageSize;
    imageRect.origin = imageOrigin;
    return imageRect;
}

- (CGRect)titleRectImageAtBottomForContentRect:(CGRect)contentRect titleRect:(CGRect)titleRect imageRect:(CGRect)imageRect {
    CGPoint titleOrigin = titleRect.origin;
    CGSize imageSize = self.currentImage.size;
    CGSize qyParm_titleSize = [self calculateTitleSizeForSystemTitleSize:titleRect.size];
    
    if (self.currentImage.size.height + qyParm_titleSize.height > contentRect.size.height) {
        imageSize.height = self.currentImage.size.height - (self.currentImage.size.height + qyParm_titleSize.height - contentRect.size.height);
    }
    
    CGFloat titleSafeWidth = contentRect.size.width - self.titleEdgeInsets.left - self.titleEdgeInsets.right;
    if (qyParm_titleSize.width > titleSafeWidth) {
        qyParm_titleSize.width = titleSafeWidth;
    }
    
    CGFloat buttonWidth = contentRect.size.width + self.contentEdgeInsets.left + self.contentEdgeInsets.right;
    CGFloat buttonHeight = contentRect.size.height + self.contentEdgeInsets.top + self.contentEdgeInsets.bottom;
    
    switch (self.contentHorizontalAlignment) {
        case UIControlContentHorizontalAlignmentCenter: {
            titleOrigin.x = (titleSafeWidth - qyParm_titleSize.width) / 2.0 + self.contentEdgeInsets.left + self.titleEdgeInsets.left;
        }
            break;
        case UIControlContentHorizontalAlignmentLeft:
        case UIControlContentHorizontalAlignmentLeading: 
            titleOrigin.x = self.contentEdgeInsets.left + self.titleEdgeInsets.left;
            break;
        case UIControlContentHorizontalAlignmentRight:
        case UIControlContentHorizontalAlignmentTrailing: 
            titleOrigin.x = buttonWidth - qyParm_titleSize.width - self.titleEdgeInsets.right - self.contentEdgeInsets.right;
            break;
        case UIControlContentHorizontalAlignmentFill: 
            titleOrigin.x = self.contentEdgeInsets.left + self.titleEdgeInsets.left;
            break;
    }
    
    if (qyParm_titleSize.height > contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom) {
        qyParm_titleSize.height = contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom;
    }
    
    switch (self.contentVerticalAlignment) {
        case UIControlContentVerticalAlignmentCenter: 
            titleOrigin.y =  (contentRect.size.height - self.titleEdgeInsets.top - self.titleEdgeInsets.bottom - (imageSize.height + qyParm_titleSize.height)) / 2.0 + self.contentEdgeInsets.top + self.titleEdgeInsets.top - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentTop: 
            titleOrigin.y = self.contentEdgeInsets.top + self.titleEdgeInsets.top - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentBottom: 
            titleOrigin.y = buttonHeight - (qyParm_titleSize.height + imageSize.height) - self.contentEdgeInsets.bottom - self.titleEdgeInsets.bottom - _imageTitleSpace * 0.5;
            break;
        case UIControlContentVerticalAlignmentFill: 
            titleOrigin.y = self.contentEdgeInsets.top + self.titleEdgeInsets.top - _imageTitleSpace * 0.5;
            break;
    }
    
    titleRect.size = qyParm_titleSize;
    titleRect.origin = titleOrigin;
    return titleRect;
}

- (CGSize)calculateTitleSizeForSystemTitleSize:(CGSize)qyParm_titleSize {
    CGSize myTitleSize = qyParm_titleSize;
    UILabel *titleLabel = [self findTitleLabel];
    if (!titleLabel) { 
        CGFloat fontSize = [UIFont buttonFontSize]; 
        if (self.font.pointSize != [UIFont buttonFontSize]) {
            fontSize = self.font.pointSize;
        }
        myTitleSize.height = ceil([self.currentTitle boundingRectWithSize:CGSizeMake(qyParm_titleSize.width, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:fontSize]} context:nil].size.height);
        myTitleSize.width = ceil([self.currentTitle boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, qyParm_titleSize.height) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:fontSize]} context:nil].size.width);
    } else { 
        myTitleSize.width = titleLabel.intrinsicContentSize.width;
        myTitleSize.height = titleLabel.intrinsicContentSize.height;
    }
    return myTitleSize;
}

- (UILabel *)findTitleLabel {
    for (UIView *subView in self.subviews) {
        if ([subView isKindOfClass:NSClassFromString(kHMD("UIButtonLabel"))]) {


            UILabel *titleLabel = (UILabel *)subView;
            return titleLabel;
        }
    }
    return nil;
}



- (void)setImagePosition:(SPButtonImagePosition)imagePosition {
    _imagePosition = imagePosition;
    [self setNeedsLayout];
}

- (void)setImageTitleSpace:(CGFloat)imageTitleSpace {
    _imageTitleSpace = imageTitleSpace;
    [self setNeedsLayout];
}
- (void)setContentHorizontalAlignment:(UIControlContentHorizontalAlignment)contentHorizontalAlignment{
    [super setContentHorizontalAlignment:contentHorizontalAlignment];
    [self setNeedsLayout];
}


- (void)setContentVerticalAlignment:(UIControlContentVerticalAlignment)contentVerticalAlignment {
    [super setContentVerticalAlignment:contentVerticalAlignment];
    [self setNeedsLayout];
}

@end
