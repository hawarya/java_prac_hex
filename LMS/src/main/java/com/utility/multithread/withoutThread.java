package com.utility.multithread;

public class withoutThread {
    void main() throws InterruptedException {
        long startTime =System.currentTimeMillis();
        uploadVideos("java");
        uploadVideos("sql");
IO.println("All uploads took "+(System.currentTimeMillis()-startTime));
    }
    static void uploadVideos(String course) throws InterruptedException {
        for(int i=1;i<=3;i++){
            IO.println("Thread "+Thread.currentThread().getName()
            +" is uploading "+ course+" video"+i);
            Thread.sleep(1000);
        }
    }
}
