class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Autogen",
                     path: inSourceBuildPath)

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --enable-libwebpmux     \
                                 --enable-libwebpdemux   \
                                 --enable-libwebpdecoder \
                                 --enable-libwebpextras  \
                                 --enable-swap-16bit-csp \
                                 --disable-static",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
