import type { Meta, StoryObj } from '@storybook/angular';
import { HelloWorld } from './hello-world';

// More on how to set up stories at: https://storybook.js.org/docs/angular/writing-stories/introduction
const meta: Meta<HelloWorld> = {
  title: 'Example/HelloWorld',
  component: HelloWorld,
  parameters: {
    // More on how to position stories at: https://storybook.js.org/docs/angular/configure/story-layout
    layout: 'fullscreen',
  },
  tags: ['autodocs'],
  argTypes: {},
};

export default meta;
type Story = StoryObj<HelloWorld>;

// More on writing stories with args: https://storybook.js.org/docs/angular/writing-stories/args
export const Default: Story = {
  args: {},
};

export const WithCustomBackground: Story = {
  args: {},
  parameters: {
    backgrounds: {
      default: 'light',
      values: [
        { name: 'light', value: '#f8f9fa' },
        { name: 'dark', value: '#343a40' },
      ],
    },
  },
};