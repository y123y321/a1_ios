//
//  NSArray+LSAdd.m
//  Platform
//
//  Created by Lee on 2021/1/30.
//  Copyright © 2021 辛未年. All rights reserved.
//

#import "NSArray+LSAdd.h"

@implementation NSArray (LSAdd)

- (id)ls_objectAtIndex:(NSInteger)index{
    if (self == nil) {
        return nil;
    }
    if (index < self.count) {
        return [self objectAtIndex:index];
    }
    return nil;
}

@end

@implementation NSMutableArray (LSAdd)

- (void)ls_addObjects:(id)object{
    if (object) {
        [self addObject:object];
    }
}

@end
