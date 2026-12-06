<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader01KK_TTS">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
	
        <div class="header_div">			
            <table class="tb_header">						
                  <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td>
                        <table class="tb_header">
                            <tr>
                                <td class="align-r">Hình thức kê khai:</td>
                                <td>+ Quyết toán riêng cho từng năm [<xsl:if test="$tkchinh/HinhThucKeKhai/quyetToanRiengTungNam = 'true' ">X</xsl:if>]</td>
                            </tr>
                            <tr>
                                <td/>
                                <td>+ Quyết toán hết vào năm đầu của kỳ thanh toán [<xsl:if test="$tkchinh/HinhThucKeKhai/quyetToanHetVaoNamDau = 'true' ">X</xsl:if>]</td>
                            </tr>
                        </table>
                    </td>
                </tr> 
                <tr>
                    <td class="align-c">
                        <i>(Trường hợp hợp đồng cho thuê tài sản có kỳ hạn thanh toán trên một năm) </i>
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[05] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[12] Tên đại lý thuế (nếu có): </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[13] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[12] Tên đại lý thuế (nếu có): </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[13] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[14]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[15]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[16] </b>Tỉnh/Thành phố: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[18]</b> Fax:
                                    </td>
                                    <td>
                                        <b>[19]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20] </b> Hợp đồng đại lý thuế: Số
                                    </td>
                                    <td colspan="2"> Ngày: 
                                    </td>
                                </tr>
                            </xsl:if>
                            <tr>
                                <td>
                                    <b>[21] </b> Văn bản uỷ quyền (nếu có): Số  <xsl:value-of select="$tkchinh/CT21/soVBUQ"/>
                                </td>
                                <td colspan="2"> Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT21/ngayVBUQ,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT21/ngayVBUQ,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT21/ngayVBUQ,'yyyy')"/></td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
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
		<xsl:call-template name="tkhaiHeader01KK_TTS">
			<xsl:with-param name="mauTKhai" select="'01/KK-TTS'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng cho hộ kinh doanh, cá nhân có hoạt động cho thuê tài sản)'"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<br/>
			<div class="content">
				<div class="b">A. Kê khai doanh thu từ hoạt động cho thuê tài sản: </div>
				<div>
					<b>[22]</b> Số, ngày Hợp đồng cho thuê tài sản (nếu có): <xsl:value-of select="$tkchinh/ct22"/>
				</div>
				<div>
					<b>[23]</b> Tổng số doanh thu phát sinh: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/> đồng. Trong đó: </div>
				<div style="padding-left:20px">
					<b>[23a]</b> Doanh thu phát sinh cho thuê bất động sản: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23a)"/> đồng. </div>
				<div style="padding-left:20px">
					<b>[23b]</b> Doanh thu phát sinh cho thuê các tài sản khác: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23b)"/> đồng. </div>
				<div>
					<b>[24]</b> Tỷ lệ GTGT ấn định: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/> %</div>
				<div>
					<b>[25]</b> Số thuế GTGT phải nộp: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/> đồng. </div>
				<div>
					<b>[26]</b> Tỷ lệ thu nhập chịu thuế TNCN ấn định: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/> %</div>
				<div>
					<b>[27]</b> Thu nhập chịu thuế TNCN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/> đồng. </div>
				<div>
					<b>[28]</b> Tổng thu nhập làm căn cứ tính giảm thuế: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/> đồng. </div>
				<div>
					<b>[29]</b> Số người tham gia kinh doanh: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/> người. </div>
				<div>
					<b>[30]</b> Số thuế phải nộp: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/> đồng.</div>
				<br/>
				<table class="tkhai_table">
					<tr class="tkhaiheader">
						<td rowspan="2">STT</td>
						<td rowspan="2">Họ và tên</td>
						<td rowspan="2">Mã số thuế</td>
						<td rowspan="2">Tỷ lệ chia TNCT</td>
						<td rowspan="2">Thuế GTGT phải nộp</td>
						<td colspan="2">Thu nhập chịu thuế</td>
						<td rowspan="2">Các khoản giảm trừ gia cảnh</td>
						<td rowspan="2">Thu nhập tính thuế</td>
						<td rowspan="2">Thuế TNCN tạm tính</td>
						<td rowspan="2">Thuế TNCN được giảm</td>
						<td rowspan="2">Thuế TNCN phải nộp</td>
					</tr>
					<tr class="tkhaiheader">
						<td>Tổng số</td>
						<td>Trong đó: thu nhập làm căn cứ tính giảm thuế</td>
					</tr>
					<tr class="tkhaiheader">
						<td>[31]</td>
						<td>[32]</td>
						<td>[33]</td>
						<td>[34]</td>
						<td>[35]</td>
						<td>[36]</td>
						<td>[37]</td>
						<td>[38]</td>
						<td>[39]</td>
						<td>[40]</td>
						<td>[41]</td>
						<td>[42]</td>
					</tr>
					<xsl:for-each select="$tkchinh/ChiTietSoThuePhaiNop/BKeSoThuePhaiNop/SoThuePhaiNop">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c">
								<xsl:value-of select="$currentRows"/>
							</td>
							<td class="align-c">
								<xsl:value-of select="ct32"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ct33"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct34)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct35)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct36)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct37)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct38)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct39)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct40)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct41)"/>
							</td>
							<td class="align-r">
								<xsl:value-of select="ihtkk:formatNumber(ct42)"/>
							</td>
						</tr>
					</xsl:for-each>
					<tr class="b">
						<td colspan="3" class="tkhaiheader">Tổng cộng</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct43)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct44)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct45)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct46)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct47)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct48)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct49)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct50)"/>
						</td>
						<td class="align-r">
							<xsl:value-of select="ihtkk:formatNumber($tkchinh/ChiTietSoThuePhaiNop/ct51)"/>
						</td>
					</tr>
				</table>
			</div>
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>			
		<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
	</xsl:template>
</xsl:stylesheet>