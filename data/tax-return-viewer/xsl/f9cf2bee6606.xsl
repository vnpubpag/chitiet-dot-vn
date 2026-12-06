<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-02-HUY-HĐBLG">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
        <div class="header_div">			
            <table class="tb_header">				
			<tr>
				<td colspan="2" style="text-align:right; padding-right:10px;">
					<div style="display:inline-block; width:250px;border:1px solid #000;border-radius:3px;padding:2px 4px;text-align:center;line-height:1.2;white-space:normal;">
						Mẫu số:
						<b>
							<xsl:value-of select="$mauTKhai"/>
						</b> <br/>
						<span class="mtatentkhai" style="font-size:9pt;">
							(<xsl:value-of select="$moTaBieuMau"/>)
						</span>
					</div>
				</td>
			</tr>
			
			<tr><td/></tr>
			<tr><td/></tr>
			
			<tr>
				<td style="width:100%;text-align:center">	
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
					<br/>-------------------------
				</td>		 
			</tr> 
					
                <tr>
					<td class="align-c"><b>THÔNG BÁO KẾT QUẢ TIÊU HỦY HÓA ĐƠN GIẤY, BIÊN LAI GIẤY</b></td>
				</tr>      			          
                <tr>
                    <td class="align-c"><br/>
                       Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>	                      
                    </td>
                </tr>
                <tr>
                    <td>	
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
							<tr>
                                <td>
                                    Phương pháp hủy hóa đơn giấy, biên lai giấy: <xsl:value-of select="$tkchinh/phuongPhapHuy"/> 
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter-02-HUY-HĐBLG">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
       <table width="100%" border="0" cellspacing="0" cellpadding="0" style="margin-top:15px;">
		<tr>
			<td width="50%"/>
			<td width="50%" class="align-c" style="padding-bottom:8px;">
				Ngày
				<xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/>
				năm
				<xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/>
			</td>
		</tr>

		<tr>
			<td/>
			<td class="align-c" style="padding-bottom:6px;">
				<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b>
			</td>
		</tr>

		<tr>
			<td/>
			<td class="align-c" style="padding-bottom:20px;">
				(Ký, ghi rõ họ, tên và đóng dấu hoặc chữ ký số tổ chức)
			</td>
		</tr>

    <!-- Khoảng trống để ký -->
		<tr>
			<td/>
			<td style="height:60px;"/>
		</tr>

		<tr>
			<td/>
			<td class="align-c" style="padding-top:5px;">
				<b>
					<xsl:value-of select="$tkchinh/nguoiDaiDien"/>
				</b>
			</td>
		</tr>
	</table>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>	
	<!-- 	<xsl:variable name="moTaBieuMau" select="''" /> -->
		 <xsl:call-template name="tkhaiHeader-02-HUY-HĐBLG">
		<xsl:with-param name="mauTKhai" select="'02/HUY-HĐBLG'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
            <div>Hồi <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayTBaoHuy,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayTBaoHuy,'mi')"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayTBaoHuy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayTBaoHuy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayTBaoHuy,'yyyy')"/>, 
			(<xsl:value-of select="$ttkthue/NNT/tenNNT"/>) thông báo hủy hóa đơn giấy, biên lai giấy như sau: </div><br/>
          <table class="tkhai_table" width="100%" style="table-layout:auto;" border="1" cellspacing="0" cellpadding="3">
			<colgroup>
				<col width="5%"/>
				<col width="40%"/>
				<col width="10%"/>
				<col width="15%"/>
				<col width="10%"/>
				<col width="10%"/>
				<col width="10%"/>
			</colgroup>

			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Tên loại hóa đơn giấy, biên lai giấy</b></td>
				<td class="align-c"><b>Mẫu số</b></td>
				<td class="align-c"><b>Ký hiệu hóa đơn giấy, biên lai giấy</b></td>
				<td class="align-c"><b>Từ số</b></td>
				<td class="align-c"><b>Đến số</b></td>
				<td class="align-c"><b>Số lượng</b></td>
			</tr>

			<tr>
				<td class="align-c">(1)</td>
				<td class="align-c">(2)</td>
				<td class="align-c">(3)</td>
				<td class="align-c">(4)</td>
				<td class="align-c">(5)</td>
				<td class="align-c">(6)</td>
				<td class="align-c">(7)</td>
			</tr>

			<xsl:for-each select="$tkchinh/BKeHDGBLG/ChiTietBKeHDGBLG">
				<xsl:variable name="currentRows" select="position()"/>
				<tr>
					<td class="align-c">
						<xsl:value-of select="$currentRows"/>
					</td>
					<td class="align-l">
						<xsl:value-of select="tenLoaiHDGBLG"/>
					</td>
					<td class="align-c">
						<xsl:value-of select="mauSo"/>
					</td>
					<td class="align-c">
						<xsl:value-of select="kyHieuHDGBLG"/>
					</td>
					<td class="align-c">
						<xsl:value-of select="tuSo"/>
					</td>
					<td class="align-c">
						<xsl:value-of select="denSo"/>
					</td>
					<td class="align-c">
						<xsl:value-of select="ihtkk:formatNumber(soLuong)"/>
					</td>
				</tr>
			</xsl:for-each>
		</table>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>	  
					<xsl:call-template name="tkhaiFooter-02-HUY-HĐBLG"/>  
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>