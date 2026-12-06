<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguPhuLuc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="tenPL_"/>
        <xsl:param name="ghiChuPL_"/>
        
        <tr>
            <td class="align-c" colspan="3" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:15%" rowSpan="2">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>(<i>
                            <xsl:value-of select="$moTaBieuMau_"/>
                        </i>)
                    </div>
                </div>	
            </td>
			 
        </tr>
        <tr>
            <td class="bketitle" colspan="3">
                <b>
                    <xsl:value-of select="$tenPL_"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c" colspan="3">
                <i>
                    <xsl:value-of select="$ghiChuPL_"/>
                </i>
            </td>
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-pluc-01-1-TBH-TB">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table class="tb_header">
                <xsl:call-template name="BieuNguPhuLuc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="tenPL_" select="$tenPL"/>
                    <xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
                </xsl:call-template>
                <tr>
                    <td colspan="3">
                        <br/>
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[01] Tên tổ chức nhận tái bảo hiểm nước ngoài hoặc tổ chức được uỷ quyền: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td class="align-l">[02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
                </tr>
                <tr>
                    <td class="align-l">[03] Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/></td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">[05] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">[05] Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
		        
    	<!--start phu luc 02-1/TBH-TB -->
  <xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_02-1_TBH_TB">	
	<xsl:variable name="pluc02" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_02-1_TBH_TB"/>
	<xsl:variable name="ghiChuPL" select="concat('(Kèm theo Thông báo (chính thức) ngày  ', $pluc02/ngayTBaoChinhThuc,')')"/>	
	<xsl:call-template name="tkhaiHeader-pluc-01-1-TBH-TB">
		<xsl:with-param name="mauTKhai" select="'02-1/TBH-TB'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'DANH MỤC HỢP ĐỒNG TÁ I BẢO HIỂM '"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL"/>
	  </xsl:call-template>
	<div class="ndungtkhai_div">
<table>
	<tr>
		<td>
		    <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Loại Hợp đồng</b></td>
							<td class="align-c" colspan="2"><b>Đại diện ký kết</b></td>
							<td class="align-c" rowspan="2"><b>Thời gian thực hiện hợp đồng</b></td>
							<td class="align-c" rowspan="2"><b>Trách nhiệm pháp lý  và cam kết của các bên </b></td>
							<td class="align-c" rowspan="2"><b>Đối tượng có thẩm quyền kết hợp đồng</b></td>
							<td class="align-c" rowspan="2"><b>Các nội dung liên quan đến thuế trong hợp đồng</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Bên Việt Nam</b><br/><i>(ghi rõ tên, mã số thuế)</i></td>
							<td class="align-c"><b>Bên nước ngoài </b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
						</tr>
						<tr>
							<td class="align-c"><b/></td>
							<td class="align-c"><b>A:  Hợp đồng TBH P$I </b></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
						</tr>
				        <xsl:for-each select="$pluc02/HopDongTBHPI/ChiTietHopDongTBHPI">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
							    <td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td><xsl:value-of select="ct2"/></td>
								<td><xsl:value-of select="ct3"/></td>
								<td><xsl:value-of select="ct4"/></td>
								<td><xsl:value-of select="ct5"/></td>
								<td><xsl:value-of select="ct6"/></td>
								<td><xsl:value-of select="ct7"/></td>
								<td><xsl:value-of select="ct8"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td class="align-c"><b/></td>
							<td class="align-c"><b>B: Hợp đồng TBH kỹ thuật</b></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
							<td class="align-c"><b/></td>
						</tr>
				        <xsl:for-each select="$pluc02/HopDongTBHKyThuat/ChiTietHopDongTBHKyThuat">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
							    <td><xsl:value-of select="$currentRows"/></td>
								<td><xsl:value-of select="ct2"/></td>
								<td><xsl:value-of select="ct3"/></td>
								<td><xsl:value-of select="ct4"/></td>
								<td><xsl:value-of select="ct5"/></td>
								<td><xsl:value-of select="ct6"/></td>
								<td><xsl:value-of select="ct7"/></td>
								<td><xsl:value-of select="ct8"/></td>
							</tr>
						</xsl:for-each>
				</table>	
		</td>
	</tr>
</table>
</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	
		<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
		</xsl:if>
	<!--end phu luc 02-1/TBH-TB-->
	</xsl:template>		
</xsl:stylesheet>