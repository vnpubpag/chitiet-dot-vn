<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbao_01_TB_HT">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/>
                            </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<!--<div align="center" style="margin:0; padding:0;"><xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/ten_cqt_CapTren"/></div>-->
					<div align="center" style="margin:0; padding:0;"><b><xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/ten_cqt_QuanLy"/></b></div>
					<!--BỘ TÀI CHÍNH  <br/>
						TỔNG CỤC THUẾ <br/>-->
						<div align="center"> ------------------<br/></div>
						 Số: <xsl:value-of select="$soTBao"/> /TB-HĐT
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
	
					----------oOo-----------<br/>
					<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
					<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/maToKhai='916'"><lable><b>Về việc tiếp nhận hồ sơ đề nghị hoàn thuế </b></lable> </xsl:if>
					<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/maToKhai='384'"><lable><b>Về việc tiếp nhận hồ sơ đề nghị hoàn thuế </b> </lable>  </xsl:if>
					<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/maToKhai='915'"><lable><b>Về việc tiếp nhận hồ sơ đề nghị hủy hồ sơ 
đề nghị hoàn thuế </b></lable> </xsl:if>
                    <xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/maToKhai='1110'"><lable><b>Về việc tiếp nhận hồ sơ đề nghị hoàn thuế</b></lable> </xsl:if>
					
					<!--<b><xsl:value-of select="$motaTBao" /></b>-->
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">

        <xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
        <xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
        <xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
        <xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>

        <!-- Mẫu 01/TB-HT -->
        <xsl:call-template name="tbao_01_TB_HT">
            <xsl:with-param name="mauTBao" select="'01/TB-HT'"/>
            <xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
            <xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
            <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
            <xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
        </xsl:call-template>

        <br/>

        <!--
            Xử lý nội dung theo mã tờ khai.

            1248:
            Hiển thị:
            "Giấy đề nghị hoàn trả khoản thu Ngân sách Nhà nước số ..."
            và nội dung tiếp nhận hồ sơ hoàn thuế.

            Các mã 916, 384, 915, 1110 giữ nguyên logic cũ.
        -->

        <xsl:choose>

            <!-- =========================================================
                 TỜ KHAI 1248
                 ========================================================= -->
            <xsl:when test="$ndungTBao/maToKhai='1248'">

                <div>
                              
                    Căn cứ
                    <lable>Giấy đề nghị hoàn trả khoản thu Ngân sách Nhà nước</lable>
                    số
                    <xsl:value-of select="$ndungTBao/soDeNghiHoan"/>
                    ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>
                    và các tài liệu kèm theo của
                    <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>,
                    mã số thuế
                    <xsl:value-of select="$NNhanTBaoThue/maNNhan"/>
                    gửi đến cơ quan thuế lúc
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
                    giờ
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
                    phút
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'ii')"/>
                    giây ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>,
                    cơ quan thuế thông báo về việc tiếp nhận hồ sơ đề nghị hoàn thuế
                    của người nộp thuế như sau:
                </div>

                <br/>

                <div>
                              -
                    Ngày cơ quan thuế tiếp nhận hồ sơ:
                    ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>
                </div>

                <br/>

                <div>
                              -
                    Mã giao dịch điện tử của hồ sơ (nếu có):
                    <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
                </div>

                <br/>

                <div>
                              -
                    Hồ sơ đề nghị hoàn thuế sẽ được cơ quan thuế tiếp tục kiểm tra
                    và trả Thông báo chấp nhận hay không chấp nhận trong thời gian
                    03 ngày làm việc kể từ ngày cơ quan thuế tiếp nhận hồ sơ đề nghị
                    hoàn thuế của người nộp thuế.
                </div>

                <br/>

                <div>
                              -
                    Nếu có vướng mắc, xin vui lòng truy cập theo đường dẫn
                    http://thuedientu.gdt.gov.vn hoặc liên hệ với
                    <xsl:value-of select="$ndungTBao/ten_cqt_QuanLy"/>
                    để được hỗ trợ.
                </div>

                <br/>

                <td>
                    <xsl:if test="$ndungTBao/soDT_CQT != ''">
                                  -
                        Số điện thoại:
                        <xsl:value-of select="$ndungTBao/soDT_CQT"/>
                    </xsl:if>
                </td>

                <br/>

                <td>
                    <xsl:if test="$ndungTBao/diaChi_CQT != ''">
                                  -
                        Địa chỉ:
                        <xsl:value-of select="$ndungTBao/diaChi_CQT"/>
                    </xsl:if>
                </td>

            </xsl:when>

            <!-- =========================================================
                 CÁC MÃ TỜ KHAI CŨ
                 ========================================================= -->
            <xsl:otherwise>

                <div>
                              
                    Căn cứ

                    <xsl:if test="$ndungTBao/maToKhai='916'">
                        <lable>Văn bản đề nghị xử lý khoản nộp thừa</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='384'">
                        <lable>Giấy đề nghị hoàn trả khoản thu Ngân sách Nhà nước</lable>
                        số
                        <xsl:value-of select="$ndungTBao/soDeNghiHoan"/>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='915'">
                        <lable>Văn bản đề nghị hủy hồ sơ đề nghị hoàn thuế số</lable>
                        <xsl:value-of select="$ndungTBao/soDeNghiHoan"/>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='1110'">
                        <lable>Giấy đề nghị hoàn trả khoản thu Ngân sách Nhà nước đối với xăng sinh học số</lable>
                        <xsl:value-of select="$ndungTBao/soDeNghiHoan"/>
                    </xsl:if>

                    ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>
                    và các tài liệu kèm theo của

                    <xsl:if test="$ndungTBao/maToKhai='916'">
                        <lable>người nộp thuế</lable>
                    </xsl:if>

                    <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>,
                    mã số thuế
                    <xsl:value-of select="$NNhanTBaoThue/maNNhan"/>
                    gửi đến cơ quan thuế lúc
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
                    giờ
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
                    phút
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'ii')"/>
                    giây ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>,
                    cơ quan thuế thông báo về việc tiếp nhận hồ sơ đề nghị hoàn thuế
                    của người nộp thuế như sau:
                </div>

                <br/>

                <div>
                              -
                    Ngày cơ quan thuế tiếp nhận hồ sơ:
                    ngày
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
                    tháng
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
                    năm
                    <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>
                </div>

                <br/>

                <div>
                              -
                    Mã giao dịch điện tử của hồ sơ (nếu có):
                    <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
                </div>

                <br/>

                <div>
                              -

                    <xsl:if test="$ndungTBao/maToKhai='916'">
                        <lable>Hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='384'">
                        <lable>Hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='1110'">
                        <lable>Hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='915'">
                        <lable>Hồ sơ đề nghị hủy hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    sẽ được cơ quan thuế tiếp tục kiểm tra và trả Thông báo
                    chấp nhận hay không chấp nhận trong thời gian 03 ngày làm việc
                    kể từ ngày cơ quan thuế tiếp nhận

                    <xsl:if test="$ndungTBao/maToKhai='916'">
                        <lable>hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='384'">
                        <lable>hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='1110'">
                        <lable>hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    <xsl:if test="$ndungTBao/maToKhai='915'">
                        <lable>hồ sơ đề nghị hủy hồ sơ đề nghị hoàn thuế</lable>
                    </xsl:if>

                    của người nộp thuế.
                </div>

                <br/>

                <div>
                              -
                    Nếu có vướng mắc, xin vui lòng truy cập theo đường dẫn
                    http://thuedientu.gdt.gov.vn hoặc liên hệ với
                    <xsl:value-of select="$ndungTBao/ten_cqt_QuanLy"/>
                    để được hỗ trợ.
                </div>

                <br/>

                <td>
                    <xsl:if test="$ndungTBao/soDT_CQT != ''">
                                  -
                        Số điện thoại:
                        <xsl:value-of select="$ndungTBao/soDT_CQT"/>
                    </xsl:if>
                </td>

                <br/>

                <td>
                    <xsl:if test="$ndungTBao/diaChi_CQT != ''">
                                  -
                        Địa chỉ:
                        <xsl:value-of select="$ndungTBao/diaChi_CQT"/>
                    </xsl:if>
                </td>

            </xsl:otherwise>

        </xsl:choose>

        <br/>

        <div>
                      
            Cơ quan thuế thông báo để
            <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>
            biết và thực hiện./.
        </div>

        <table style="page-break-inside: avoid;">
            <tr>
                <td>
                    <div id="sigDiv"/>
                </td>
            </tr>
        </table>

    </xsl:template>	
</xsl:stylesheet>