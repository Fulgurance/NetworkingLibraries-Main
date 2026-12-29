class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr              \
                                 --disable-static            \
                                 --with-openssl              \
                                 --enable-threaded-resolver  \
                                 --with-ca-path=/etc/ssl/certs",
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
