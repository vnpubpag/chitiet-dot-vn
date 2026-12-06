<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_pluc_CNKD_BDS_TCKT">
    <xsl:param name="mauTKhai"/>
    <xsl:param name="moTaBieuMau"/>
    <xsl:param name="ghuchuTK"/>
    <xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_CANHAN_TTS"/>
    <div class="header_div">
        <table>

            <table class="ttinnnt_table">
                <td style="width:77%;text-align:center">
                    

                    <b>PHỤ LỤC</b>
					<br/>

                    <b>BẢNG KÊ CHI TIẾT CÁ NHÂN CHO THUÊ BẤT ĐỘNG SẢN</b>
                    <br/>
 (Kèm theo tờ khai 01/CNKD-TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản)
                </td>
                <td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
                    <div class="bieu_mau_div">
                        <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                            

                            <span class="mtatentkhai" style="font-size:9pt">(
                                <xsl:value-of select="$moTaBieuMau"/>
                                ) </span>
                        </div>
                    </div>
                </td>
                <!--       <tr>
                           <td class="align-c" >
                            <b>[01]</b> Kỳ tính thuế:
                              <xsl:if test="$kieuKy='Y'"> [01e]<xsl:value-of select= "ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>

                            </xsl:if>

                            <xsl:if test="$kieuKy='Q'">[01b] <xsl:value-of select= "ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
                                (Từ tháng: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/>
                      &#160;

                     &#160; Đến tháng <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>)

                            </xsl:if>


                                <xsl:if test="$kieuKy='M'"> [01a] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  

                                </xsl:if>

                        </td>
                        </tr>
                        <tr>
                            <td class="align-c">
                                <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
                                    <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [&#32;]
                                </xsl:if>
                                <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
                                    <b>[02]</b> Lần đầu: [&#32;] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]
                                </xsl:if>
                            </td>
                        </tr> -->
                <tr>
                    <td colspan="3">
                        <b>[01] Tổ chức khai, nộp thuế thay theo pháp luật quản lý thuế:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[02]</b> Mã số thuế:
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[03]</b> Địa chỉ nơi có bất động sản cho thuê:
                    </td>
                </tr>

                <tr>
                    <td colspan="3">
                        <b>[03.1]</b> Xã/phường/đặc khu:
                        <xsl:value-of select="$pl01/DiaChi_BDS/ten_xa"/>
                    </td>
                </tr>

                <tr>
                    <td colspan="3">
                        <b>[03.2]</b> Tỉnh/TP:
                        <xsl:value-of select="$pl01/DiaChi_BDS/ten_tinh"/>
                    </td>
                </tr>


            </table>

        </table>

    </div>
</xsl:template>
 <xsl:template name="tkhaiFooter_PL_01TCKT_BDS">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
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
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
			<div><b><u>Ghi chú:</u></b></div>
			<div><i>Chỉ tiêu [09]: Trường hợp cá nhân có nhiều bất động sản cho thuê ở các địa điểm khác nhau và có quy định bên đi thuê khai thay, nộp thay thuế, khi lựa chọn hợp đồng cho thuê bất động sản để áp dụng mức được trừ khi tính thuế thu nhập cá nhân, cá nhân cho thuê bất động sản và bên thuê phải quy định rõ trong hợp đồng cho thuê bất động sản nội dung khai thay, nộp thay thuế và số tiền được trừ khi tính thuế thu nhập cá nhân. Trường hợp hợp đồng cho thuê bất động sản có quy định khai thay, nộp thay nhưng chưa trừ đủ 500 triệu đồng thì cá nhân được tiếp tục lựa chọn các hợp đồng cho thuê bất động sản khác để tiếp tục được trừ  cho đến khi trừ đủ 500 triệu đồng.</i></div>
			<br/>
			<div><i>- Trường hợp tổ chức khai thuế thay, nộp thuế thay cho nhiều bất động sản cho thuê thì lập tờ khai theo từng địa bàn xã/phường/đặc khu nơi có bất động sản cho thuê.</i></div>
	</div>
</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 50/2026/TT-BTC ngày 13 tháng 5 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_CANHAN_TTS">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_CANHAN_TTS"/>
			<xsl:call-template name="tkhaiHeader_pluc_CNKD_BDS_TCKT">
		<xsl:with-param name="mauTKhai" select="'02/BK-KTBĐS '"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN CHO THUÊ BẤT ĐỘNG SẢN'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai 01/TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ tên bên cho thuê bất động sản</b></td>
				<td class="align-c"><b>Mã số thuế/Số định danh cá nhân của bên cho thuê bất động sản</b></td>
				<td class="align-c"><b>Địa chỉ bất động sản cho thuê (Số nhà, đường phố/xóm/ấp/ thôn)</b></td>
				<td class="align-c"><b>Tổng doanh thu phát sinh trong kỳ</b></td>
				<td class="align-c"><b>Doanh thu được trừ để xác định doanh thu tính thuế</b></td>
				<td class="align-c"><b>Cá nhân thuộc diện không phải nộp thuế</b></td>
				<td class="align-c"><b>HKD, CNKD thuộc diện giảm thuế TNCN theo NQ43/2026/QH16</b></td>
				<td class="align-c"><b>Số thuế GTGT phải nộp</b></td>
				<td class="align-c"><b/><b>Số thuế TNCN phải nộp</b></td>
				
			</tr>
			<tr>
			    <td class="align-c">[04]</td>
			    <td class="align-c">[05]</td>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
				<td class="align-c">[08]</td>
				<td class="align-c">[09]</td>
				<td class="align-c">[10]</td>
				<td class="align-c">[10a]</td>
				<td class="align-c">[11]=[08]x5%</td>
				<td class="align-c">[12]=([08]-[09])x5%</td>
			</tr>
				<!--	<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ tên cá nhân</b></td>
				<td class="align-c"><b>Mã số thuế/Số định danh cá nhân </b></td>
				<td class="align-c"><b>Doanh thu trong năm</b></td>
				<td class="align-c"><b>Doanh thu thuộc diện khấu trừ thuế trong năm</b></td>
				<td class="align-c"><b>Số thuế đã khấu trừ trong năm</b></td>
				
			</tr>
			<tr>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
				<td class="align-c">[08]</td>
				<td class="align-c">[09]</td>
				<td class="align-c">[10]</td>
				<td class="align-c">[11]</td>
				
			</tr>-->
			
				<xsl:for-each select="$pl01/CTietBKeCNTTS">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct05"/></td>
							  <td class="align-c"><xsl:value-of select="ct06"/></td>
							   <td class="align-c"><xsl:value-of select="ct07_diaChi"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct08)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							  <td class="align-c"><xsl:if test="ct10='true' or ct10='1'">[x]</xsl:if></td>
							  <td class="align-c"><xsl:if test="ct10a='true' or ct10a='1'">[x]</xsl:if></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							 
						</tr>
				</xsl:for-each>
						
							<tr>
				
				<td colspan="4" class="align-c"><b>TỔNG CỘNG</b></td>
				                <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_doanhThu)"/></b></td>
				                <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_duocTru)"/></b></td>
								<td/>
								<td/>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_thueGTGT)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_thueTNCN)"/></b></td>
			</tr>
							
			
		</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_PL_01TCKT_BDS">
	</xsl:call-template>
	</xsl:if><table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>