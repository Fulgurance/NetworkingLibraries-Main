class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Autogen",
                     path: buildPath)

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --enable-libwebpmux     \
                                 --enable-libwebpdemux   \
                                 --enable-libwebpdecoder \
                                 --enable-libwebpextras  \
                                 --enable-swap-16bit-csp \
                                 --disable-static",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
