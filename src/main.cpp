#define GLFW_INCLUDE_NONE
#include <glad/gl.h>
#include <GLFW/glfw3.h>

#include <iostream>
#include <cmath>
#include <vector>

#define M_PI 3.14159265359
#define M_TWO_PI 6.28318530718

#define WINDOW_WIDTH 640
#define WINDOW_HEIGHT 480

void error_callback(int error, const char* description) {
        fprintf(stderr, "Error: %s\n", description);
}

int main(void) {
        if (!glfwInit()) return 1;

        glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
        glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
        glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
    
        GLFWwindow *window = glfwCreateWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "snake", NULL, NULL);

        if (!window) { 
                glfwTerminate(); return 1; 
        }

        glfwMakeContextCurrent(window);

        int init_gl = gladLoadGL(glfwGetProcAddress);

        if (!init_gl) { 
                fprintf(stderr, "glad load failed\n"); 
                return 1; 
        }

        while (!glfwWindowShouldClose(window)) {
                glClearColor(0.1f, 0.2f, 0.3f, 1.0f);
                glClear(GL_COLOR_BUFFER_BIT);
                
                glfwSwapBuffers(window);
                glfwPollEvents();
        }

        glfwTerminate();
        return 0;
}